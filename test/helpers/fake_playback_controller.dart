import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';

/// 一次「以某個佇列從第幾首開始播放」的請求。
class PlayRequest {
  const PlayRequest(this.tracks, this.index, this.initialPosition);

  final List<Track> tracks;
  final int index;
  final Duration? initialPosition;

  /// 佇列的曲名,依序。
  List<String> get titles => [for (final t in tracks) t.title];

  /// 起始的那一首。
  Track get track => tracks[index];
}

/// 測試用播放控制:不啟動播放器,只記下被要求播放什麼。
/// 沒實作到的成員被呼叫時直接丟錯,提醒補上。
class FakePlaybackController implements PlaybackController {
  /// [playTracksAt] 收到的請求,依呼叫順序。
  final List<PlayRequest> requests = [];

  /// [playTrack] 收到的曲目,依呼叫順序。
  final List<Track> playedTracks = [];

  @override
  Future<bool> playTracksAt(
    List<Track> tracks,
    int index, {
    Duration? initialPosition,
  }) async {
    requests.add(PlayRequest(List.of(tracks), index, initialPosition));
    return true;
  }

  @override
  Future<bool> playTrack(Track track) async {
    playedTracks.add(track);
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    'FakePlaybackController 尚未實作 ${invocation.memberName}',
  );
}
