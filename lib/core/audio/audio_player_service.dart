import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:rxdart/rxdart.dart';

import 'package:seek_player/features/music_list/models/track.dart';

/// 進度條所需的合併資料。
class PositionData {
  const PositionData(this.position, this.buffered, this.duration);

  final Duration position;
  final Duration buffered;
  final Duration duration;
}

/// 播放模式:順序播放、清單循環、單曲循環、隨機播放。
/// 底層由 [LoopMode] 與「是否隨機」兩個獨立狀態組合而成,見 [AudioPlayerService.setPlayMode]。
enum PlayMode {
  sequential,
  repeatAll,
  repeatOne,
  shuffle;

  /// 供單一 icon button 依序循環切換用。
  PlayMode get next => switch (this) {
    PlayMode.sequential => PlayMode.repeatAll,
    PlayMode.repeatAll => PlayMode.repeatOne,
    PlayMode.repeatOne => PlayMode.shuffle,
    PlayMode.shuffle => PlayMode.sequential,
  };
}

/// 封裝 just_audio 的 [AudioPlayer]，提供本機播放清單、背景播放與通知列控制。
class AudioPlayerService {
  AudioPlayerService() {
    _player.setLoopMode(LoopMode.all);
  }

  final AudioPlayer _player = AudioPlayer();

  static const _restartThreshold = Duration(seconds: 3);

  /// 讓 seek 後的播放位置與實際聲音對齊,歌詞才不會越後面越慢。
  ///
  /// 沒有 Xing/VBRI header 的 mp3,預設以「位元率 × 時間」估算 seek 的位元組位置;
  /// header 標示的位元率與實際只要差一點(例如標 64 kbps、實際 63.7 kbps),
  /// 誤差就會隨時間等比例放大。改以逐 frame 建立的索引 seek(Android)與
  /// 精確時間軸(iOS)換取準確位置,代價是往後 seek 時需多讀一段檔案。
  static const _preciseSeekOptions = ProgressiveAudioSourceOptions(
    androidExtractorOptions: AndroidExtractorOptions(
      mp3Flags: AndroidExtractorOptions.flagMp3EnableIndexSeeking,
    ),
    darwinAssetOptions: DarwinAssetOptions(
      preferPreciseDurationAndTiming: true,
    ),
  );

  AudioPlayer get player => _player;

  Stream<PlayerState> get playerStateStream => _player.playerStateStream;
  Stream<int?> get currentIndexStream => _player.currentIndexStream;
  Stream<bool> get shuffleModeEnabledStream => _player.shuffleModeEnabledStream;
  Stream<LoopMode> get loopModeStream => _player.loopModeStream;
  Stream<double> get speedStream => _player.speedStream;
  bool get playing => _player.playing;
  int? get currentIndex => _player.currentIndex;
  double get speed => _player.speed;

  /// 目前播放模式,由隨機開關與循環模式即時組合而成。
  PlayMode get playMode =>
      _playModeOf(_player.shuffleModeEnabled, _player.loopMode);

  Stream<PlayMode> get playModeStream =>
      Rx.combineLatest2<bool, LoopMode, PlayMode>(
        shuffleModeEnabledStream,
        loopModeStream,
        _playModeOf,
      );

  Stream<PositionData> get positionDataStream =>
      Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
        _player.positionStream,
        _player.bufferedPositionStream,
        _player.durationStream,
        (pos, buf, dur) =>
            PositionData(pos, buf, dur ?? _taggedDuration ?? Duration.zero),
      );

  /// 播放器尚未得知總長度時,退回曲目 metadata 記錄的長度。
  ///
  /// 啟用 index seeking 後,沒有 Xing/VBRI header 的 mp3 要等整個檔案讀完
  /// 才知道總長度,這段期間 [AudioPlayer.duration] 為 null;沒有這個退路的話
  /// 進度條會因總長度為 0 而無法拖曳。
  Duration? get _taggedDuration {
    final tag = _player.sequenceState?.currentSource?.tag;
    return tag is MediaItem ? tag.duration : null;
  }

  /// 以整個音樂庫建立播放清單，並從 [initialIndex] 開始播放。
  /// [artUris] 為 trackId → 通知列 / 鎖定畫面封面 URI,查無者不帶封面。
  Future<void> setPlaylist(
    List<Track> tracks, {
    int initialIndex = 0,
    Duration? initialPosition,
    Map<String, Uri> artUris = const {},
  }) async {
    if (tracks.isEmpty) return;
    final source = ConcatenatingAudioSource(
      children: [
        for (final t in tracks)
          ProgressiveAudioSource(
            Uri.parse(t.uri),
            options: _preciseSeekOptions,
            tag: MediaItem(
              id: t.trackId,
              title: t.title,
              artist: t.artist ?? '',
              album: t.album,
              duration: t.duration,
              artUri: artUris[t.trackId],
            ),
          ),
      ],
    );
    await _player.setAudioSource(
      source,
      initialIndex: initialIndex,
      initialPosition: initialPosition,
    );
  }

  Future<void> play() => _player.play();
  Future<void> pause() => _player.pause();
  Future<void> seek(Duration position) => _player.seek(position);
  Future<void> seekToNext() => _player.seekToNext();

  /// 若目前曲目已播放超過 [_restartThreshold]，重置本曲進度到開頭；
  /// 否則（剛播放不久）才真的跳到上一首。
  Future<void> seekToPrevious() {
    if (_player.position > _restartThreshold) {
      return _player.seek(Duration.zero);
    }
    return _player.seekToPrevious();
  }

  Future<void> setLoopMode(LoopMode mode) => _player.setLoopMode(mode);
  Future<void> setShuffle(bool enabled) =>
      _player.setShuffleModeEnabled(enabled);

  /// 套用整合播放模式:隨機播放時維持清單循環,避免洗完一輪就停播。
  Future<void> setPlayMode(PlayMode mode) async {
    switch (mode) {
      case PlayMode.sequential:
        await setShuffle(false);
        await setLoopMode(LoopMode.off);
      case PlayMode.repeatAll:
        await setShuffle(false);
        await setLoopMode(LoopMode.all);
      case PlayMode.repeatOne:
        await setShuffle(false);
        await setLoopMode(LoopMode.one);
      case PlayMode.shuffle:
        await setShuffle(true);
        await setLoopMode(LoopMode.all);
    }
  }

  /// 設定播放速度（0.5x ~ 4.0x）。
  Future<void> setSpeed(double speed) =>
      _player.setSpeed(speed.clamp(0.5, 4.0));

  /// 相對目前位置快進（正值）或快退（負值），並夾在 [0, 總時長] 範圍內。
  Future<void> seekRelative(Duration delta) {
    final duration = _player.duration ?? _taggedDuration ?? Duration.zero;
    var target = _player.position + delta;
    if (target < Duration.zero) target = Duration.zero;
    if (duration > Duration.zero && target > duration) target = duration;
    return _player.seek(target);
  }

  void dispose() => _player.dispose();
}

/// 隨機開關優先於循環模式:一旦隨機開啟即視為 [PlayMode.shuffle]。
PlayMode _playModeOf(bool shuffleEnabled, LoopMode loopMode) {
  if (shuffleEnabled) return PlayMode.shuffle;
  return switch (loopMode) {
    LoopMode.off => PlayMode.sequential,
    LoopMode.all => PlayMode.repeatAll,
    LoopMode.one => PlayMode.repeatOne,
  };
}

final audioPlayerServiceProvider = Provider<AudioPlayerService>((ref) {
  final service = AudioPlayerService();
  ref.onDispose(service.dispose);
  return service;
});
