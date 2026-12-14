import 'package:just_audio/just_audio.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';

/// 測試用播放器服務:不建立 just_audio 的播放器。曲目清單只在「播放中的那一列」
/// 用到 [playerStateStream] 決定指示器要不要跳動。
/// 沒實作到的成員被呼叫時直接丟錯,提醒補上。
class FakeAudioPlayerService implements AudioPlayerService {
  FakeAudioPlayerService({this.playing = false});

  @override
  final bool playing;

  @override
  Stream<PlayerState> get playerStateStream =>
      Stream.value(PlayerState(playing, ProcessingState.ready));

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    'FakeAudioPlayerService 尚未實作 ${invocation.memberName}',
  );
}
