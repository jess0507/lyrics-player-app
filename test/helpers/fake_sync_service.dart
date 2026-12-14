import 'package:seek_player/core/sync/sync_service.dart';

/// 測試用同步服務:不連 Firebase,只記錄被呼叫的次數。
/// 沒實作到的成員被呼叫時直接丟錯,提醒補上。
class FakeSyncService implements SyncService {
  /// 統計重設後要求上傳歸零快照的次數。
  int uploadAfterResetCount = 0;

  @override
  Future<void> uploadAfterReset() async => uploadAfterResetCount++;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('FakeSyncService 尚未實作 ${invocation.memberName}');
}
