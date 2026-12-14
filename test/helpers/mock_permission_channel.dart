import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/core/permissions/permission_service.dart';

/// permission_handler 的 method channel。
const _channel = MethodChannel('flutter.baseflow.com/permissions/methods');

/// permission_handler 的狀態碼。
const _denied = 0;
const _granted = 1;

/// 讓讀取音訊的權限查詢 / 請求固定回 [granted](測試結束自動還原)。
///
/// `permissionService` 是全域物件、換不掉,只能從 channel 這一層接手;
/// 沒接的話曲目清單為空時的自動重新掃描會丟 `MissingPluginException`。
void mockAudioPermission(WidgetTester tester, {required bool granted}) {
  // 「要檢查哪個權限」快取在 static 的 Future,不能沿用上一個案例留下的。
  PermissionService.debugResetAudioReadPermission();
  final status = granted ? _granted : _denied;
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(_channel, (call) async {
    switch (call.method) {
      case 'checkPermissionStatus':
        return status;
      case 'requestPermissions':
        return {for (final p in call.arguments as List) p as int: status};
      default:
        return null;
    }
  });
  addTearDown(() => messenger.setMockMethodCallHandler(_channel, null));
}
