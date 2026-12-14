import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';

/// 測試用音樂庫:不碰 MediaStore 與權限,直接回傳指定的曲目,並記下重新掃描
/// 被呼叫的次數。
class FakeMusicLibrary extends MusicLibrary {
  /// 一開始就載入完成,內容為 [tracks]。
  FakeMusicLibrary(List<Track> tracks) : _initial = Future.value(tracks);

  /// 一開始停在載入中,直到 [pending] 完成。
  FakeMusicLibrary.loading(Future<List<Track>> pending) : _initial = pending;

  final Future<List<Track>> _initial;

  /// 下一次 [refresh] 掃到的曲目;null 為維持目前的內容。
  List<Track>? rescanResult;

  /// [refresh](請求權限後的重新掃描)被呼叫的次數。
  int refreshCount = 0;

  /// [refreshIfGranted](靜默重新掃描)被呼叫的次數。
  int refreshIfGrantedCount = 0;

  @override
  Future<List<Track>> build() => _initial;

  @override
  Future<void> refresh() async {
    refreshCount++;
    state = AsyncData(rescanResult ?? state.valueOrNull ?? const []);
  }

  @override
  Future<void> refreshIfGranted() async {
    refreshIfGrantedCount++;
  }
}
