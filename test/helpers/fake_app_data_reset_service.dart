import 'package:seek_player/features/profile/reset/app_data_reset_service.dart';

/// 測試用的「重置 app 資料」服務:不清任何東西,只記錄被呼叫的次數。
/// 回 true(視為系統已清除),呼叫端就不會再去重啟 app。
class FakeAppDataResetService implements AppDataResetService {
  int resetCount = 0;

  @override
  Future<bool> reset() async {
    resetCount++;
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    'FakeAppDataResetService 尚未實作 ${invocation.memberName}',
  );
}
