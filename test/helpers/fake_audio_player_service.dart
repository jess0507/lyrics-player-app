import 'dart:async';

import 'package:just_audio/just_audio.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';

/// 測試用播放器服務:不建立 just_audio 的播放器,播放狀態與位置放在記憶體。
/// 曲目清單「播放中的那一列」與 mini player 用到的成員都在這裡;
/// [play] / [pause] 會真的切換狀態並通知畫面,切歌只記錄次數。
/// 沒實作到的成員被呼叫時直接丟錯,提醒補上。
class FakeAudioPlayerService implements AudioPlayerService {
  FakeAudioPlayerService({
    bool playing = false,
    ProcessingState processingState = ProcessingState.ready,
    Duration position = Duration.zero,
    Duration duration = Duration.zero,
  }) : _state = PlayerState(playing, processingState),
       _position = PositionData(position, Duration.zero, duration);

  PlayerState _state;
  PositionData _position;
  final _changes = StreamController<void>.broadcast();

  /// 各播放控制被呼叫的次數。
  int playCount = 0;
  int pauseCount = 0;
  int nextCount = 0;
  int previousCount = 0;

  /// 每次訂閱先送目前的值,之後有變動再送。
  Stream<T> _watch<T>(T Function() current) => Stream.multi((controller) {
    controller.add(current());
    final sub = _changes.stream.listen((_) => controller.add(current()));
    controller.onCancel = sub.cancel;
  });

  /// 模擬播放進度前進到 [position]。
  void setPosition(Duration position) {
    _position = PositionData(position, _position.buffered, _position.duration);
    _changes.add(null);
  }

  @override
  bool get playing => _state.playing;

  @override
  Stream<PlayerState> get playerStateStream => _watch(() => _state);

  @override
  Stream<PositionData> get positionDataStream => _watch(() => _position);

  @override
  late final AudioPlayer player = _FakeAudioPlayer(this);

  @override
  Future<void> play() async {
    playCount++;
    _state = PlayerState(true, _state.processingState);
    _changes.add(null);
  }

  @override
  Future<void> pause() async {
    pauseCount++;
    _state = PlayerState(false, _state.processingState);
    _changes.add(null);
  }

  @override
  Future<void> seekToNext() async => nextCount++;

  @override
  Future<void> seekToPrevious() async => previousCount++;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    'FakeAudioPlayerService 尚未實作 ${invocation.memberName}',
  );
}

/// [FakeAudioPlayerService.player]:畫面直接向底層播放器要的只有播放位置。
class _FakeAudioPlayer implements AudioPlayer {
  _FakeAudioPlayer(this._service);

  final FakeAudioPlayerService _service;

  @override
  Stream<Duration> get positionStream =>
      _service._watch(() => _service._position.position);

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    'FakeAudioPlayerService.player 尚未實作 ${invocation.memberName}',
  );
}
