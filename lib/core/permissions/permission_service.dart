import 'dart:io';

import 'package:flutter/material.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:seek_player/core/permissions/permission_dialogs.dart';

/// 權限請求流程：先顯示自訂說明 Dialog（rationale），再呼叫系統權限請求，
/// 永久拒絕時引導使用者前往「應用程式設定」。
class PermissionService {
  const PermissionService();

  /// Android 13(API 33)起讀取音訊檔改用 `READ_MEDIA_AUDIO`。
  static const _androidMediaPermissionsSdk = 33;

  static Future<Permission>? _audioReadPermission;

  /// 清掉 [audioReadPermission] 的快取。測試的每個案例各有自己的假時鐘,
  /// 沿用上一個案例留下的 Future 會永遠等不到結果,所以每個案例開始前重設。
  @visibleForTesting
  static void debugResetAudioReadPermission() => _audioReadPermission = null;

  /// 讀取本機音訊實際要檢查的權限:Android 13+ 是 [Permission.audio]
  /// (`READ_MEDIA_AUDIO`),Android 12 以下是 [Permission.storage]
  /// (`READ_EXTERNAL_STORAGE`)。permission_handler 在 Android 12 以下對
  /// [Permission.audio] 一律回 denied,不能直接拿來判斷。
  Future<Permission> audioReadPermission() =>
      _audioReadPermission ??= _resolveAudioReadPermission();

  static Future<Permission> _resolveAudioReadPermission() async {
    if (!Platform.isAndroid) return Permission.audio;
    try {
      final device = await OnAudioQuery().queryDeviceInfo();
      return device.version >= _androidMediaPermissionsSdk
          ? Permission.audio
          : Permission.storage;
    } catch (_) {
      // 查不到系統版本時不快取,下次再查;先當作新版 Android。
      _audioReadPermission = null;
      return Permission.audio;
    }
  }

  /// 是否已取得讀取本機音訊的權限(不彈任何對話框)。
  Future<bool> hasAudioPermission() async {
    final status = await (await audioReadPermission()).status;
    return status.isGranted || status.isLimited;
  }

  /// 確保已取得讀取本機音訊的權限。回傳是否已授權。
  Future<bool> ensureAudioPermission(BuildContext context) async {
    final permission = await audioReadPermission();
    var status = await permission.status;
    if (status.isGranted || status.isLimited) return true;

    if (!context.mounted) return false;
    final agreed = await showPermissionRationaleDialog(context);
    if (agreed != true) return false;

    status = await permission.request();
    if (status.isGranted || status.isLimited) return true;

    if (status.isPermanentlyDenied && context.mounted) {
      final goSettings = await showOpenSettingsDialog(context);
      if (goSettings == true) await openAppSettings();
    }
    return false;
  }

  /// 通知列播放控制需要的通知權限（Android 13+）；失敗不阻擋播放。
  Future<void> requestNotificationPermission() async {
    final status = await Permission.notification.status;
    if (status.isDenied) {
      await Permission.notification.request();
    }
  }
}

const permissionService = PermissionService();
