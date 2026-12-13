import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// 回報已捕捉的錯誤到 Crashlytics;預設為非致命。
///
/// Firebase 未初始化(未設定 / 啟動時初始化失敗)時安靜略過;
/// debug build 由 main.dart 關閉收集,上報為 no-op——但仍會 [debugPrint],
/// 讓本機開發時在 console 直接看到錯誤與 stack trace。
/// [information] 為協助判讀的附加資訊,會隨該筆事件顯示在 Crashlytics。
/// [fatal] 為 true 時該筆事件列為 crash(計入 crash-free 統計),
/// 用於已接住、但仍想當成 crash 追蹤的錯誤。
void reportError(
  Object error,
  StackTrace stack, {
  String? reason,
  Iterable<Object> information = const [],
  bool fatal = false,
}) {
  debugPrint('[reportError] ${reason ?? error.runtimeType}\n$error\n$stack');
  if (Firebase.apps.isEmpty) return;
  unawaited(
    FirebaseCrashlytics.instance.recordError(
      error,
      stack,
      reason: reason,
      information: information,
      fatal: fatal,
    ),
  );
}

/// 把 [keys] 寫成 Crashlytics 自訂金鑰,之後的回報(含 crash)都會帶上。
///
/// Firebase 未初始化時安靜略過;寫入失敗也不往外拋,以免蓋掉呼叫端
/// 正在處理的原始錯誤。
Future<void> setCrashKeys(Map<String, String> keys) async {
  debugPrint('[setCrashKeys] $keys');
  if (Firebase.apps.isEmpty) return;
  try {
    for (final entry in keys.entries) {
      await FirebaseCrashlytics.instance.setCustomKey(entry.key, entry.value);
    }
  } catch (e) {
    debugPrint('[setCrashKeys] 寫入失敗: $e');
  }
}

/// 將登入使用者的 uid 綁定到 Crashlytics,之後的回報都會帶上該識別。
///
/// 登出時清空。僅記 uid 不記 email,避免把 PII 傳進 Crashlytics。
/// 須在 Firebase 初始化成功後呼叫。
void bindCrashUserIdentifier() {
  FirebaseAuth.instance.authStateChanges().listen((user) {
    unawaited(FirebaseCrashlytics.instance.setUserIdentifier(user?.uid ?? ''));
  });
}
