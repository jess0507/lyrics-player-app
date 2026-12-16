import 'dart:async';

import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart' show PlayerInterruptedException;

import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/core/crash_reporter.dart';
import 'package:seek_player/features/cover/services/notification_artwork_resolver.dart';
import 'package:seek_player/features/lyrics/background/lyrics_l10n_resolver.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/profile/statistics/services/statistics_service.dart';
import 'package:seek_player/features/tools/models/track_file_stat.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';
import 'package:seek_player/shared/widgets/app_toast.dart';

/// 串接音樂庫、音訊服務與統計：負責「從某首開始播放」與背景統計收集。
class PlaybackController {
  PlaybackController(this.ref) {
    _setupListeners();
  }

  final Ref ref;
  final List<StreamSubscription<dynamic>> _subs = [];
  Timer? _listenTimer;

  /// 目前送進播放器的佇列(可能是整個音樂庫,也可能是某個播放清單)。
  /// 統計以此對齊 currentIndex,而非永遠用音樂庫。
  List<Track> _queue = const [];

  /// 佇列是啟動時預先載入(見 [_preloadFirstTrack])、還沒真正播放過。
  /// 期間不記播放紀錄,等第一次開始播放才補記。
  bool _preloaded = false;

  /// 啟動時的預先載入只嘗試一次。
  bool _preloadAttempted = false;

  /// [playTracksAt] 被呼叫的次數;預先載入用來判斷等待期間使用者是否已自行播放。
  int _playRequests = 0;

  AudioPlayerService get _audio => ref.read(audioPlayerServiceProvider);

  /// 目前已掃描完成的曲目清單（掃描中／失敗時為空）。
  List<Track> get _tracks =>
      ref.read(musicLibraryProvider).valueOrNull ?? const [];

  void _setupListeners() {
    // 切換到某首（含初次載入）時記錄一次播放。
    _subs.add(
      _audio.currentIndexStream.listen((index) {
        // 預先載入只是讓 mini player 有曲目可顯示,不算播放。
        if (_preloaded) return;
        _recordPlayAt(index);
      }),
    );

    // 預先載入後第一次開始播放(mini player 的播放鍵,或點了任一首)才補記
    // 播放紀錄。不能只靠上面的 currentIndexStream:它只在 index 改變時
    // 才送出,播的若正好是預先載入的那個 index 就不會再送一次。
    _subs.add(
      _audio.player.playingStream.listen((playing) {
        if (!playing || !_preloaded) return;
        _preloaded = false;
        _recordPlayAt(_audio.currentIndex);
      }),
    );

    // 播放途中輪到的曲目載不起來(多半是檔案在上次掃描後被刪):播放器會
    // 自己跳下一首,這裡只負責重新掃描,把不存在的曲目從曲庫拿掉。
    _subs.add(
      _audio.player.playbackEventStream.listen(
        (_) {},
        onError: (Object e, StackTrace _) => _rescanAfterLoadFailure(e),
      ),
    );

    // 音樂庫就緒後預先載入第一首(啟動時未授權的話,等授權後掃描完成)。
    // 排序要用到檔案 stat,所以等 stat 算完才載入:stat 隨音樂庫重算,
    // 音樂庫剛到時讀到的還是上一輪(空音樂庫)的空結果,拿來排序等於沒排,
    // 第一首就會跟 Songs 頁對不上。
    ref.listen(trackFileStatsProvider, (_, next) {
      if (next.isLoading || !next.hasValue) return;
      final tracks = _tracks;
      if (tracks.isEmpty) return;
      unawaited(_preloadFirstTrack(tracks, next.requireValue));
    }, fireImmediately: true);

    // 以 5 秒取樣累加實際聆聽時長（記在目前播放的曲目上）。
    _listenTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!_audio.playing) return;
      final index = _audio.currentIndex;
      final queue = _queue;
      if (index == null || index < 0 || index >= queue.length) return;
      ref
          .read(statisticsControllerProvider.notifier)
          .addListenTime(queue[index], const Duration(seconds: 5));
    });

    ref.onDispose(() {
      for (final s in _subs) {
        s.cancel();
      }
      _listenTimer?.cancel();
    });
  }

  /// 上一次記錄播放時的佇列與位置,用來避免同一次播放被記兩次
  /// (見 [_recordPlayAt])。
  List<Track>? _recordedQueue;
  int? _recordedIndex;

  /// 記錄佇列中第 [index] 首的一次播放(統計 + 最近播放)。
  ///
  /// 同一份佇列的同一個位置連續來兩次時只記一次:[playTracksAt] 載入後會
  /// 主動記一次,currentIndexStream / playingStream 也可能為同一次播放再送來。
  void _recordPlayAt(int? index) {
    final queue = _queue;
    if (index == null || index < 0 || index >= queue.length) return;
    if (identical(queue, _recordedQueue) && index == _recordedIndex) return;
    _recordedQueue = queue;
    _recordedIndex = index;
    final track = queue[index];
    ref.read(statisticsControllerProvider.notifier).recordPlay(track);
    ref.read(playlistRepositoryProvider).recordRecentlyPlayed(track.trackId);
  }

  /// 啟動時把音樂庫載入播放器但不播放,讓 mini player 一開始就有曲目顯示。
  ///
  /// 停在上次播放的那首(「最近播放」的最新一筆,從頭開始);沒有播放紀錄
  /// 或該曲已不在音樂庫時,停在第一首。佇列一律是整個音樂庫,順序與
  /// 本地音樂(Songs)頁的預設排序一致;[stats] 須是以 [library] 算出的檔案 stat。
  /// 使用者已自行播放(或已載入過)就不做;載入失敗只回報、不提示。
  Future<void> _preloadFirstTrack(
    List<Track> library,
    Map<String, TrackFileStat> stats,
  ) async {
    if (_preloadAttempted || _playRequests > 0) return;
    _preloadAttempted = true;
    try {
      final tracks = const TrackSort().apply(
        library,
        stats,
        ref.read(trackPlayStatsProvider),
      );
      var artUris = const <String, Uri>{};
      try {
        artUris = await ref
            .read(notificationArtworkResolverProvider)
            .resolve(tracks);
      } catch (e, s) {
        reportError(e, s, reason: 'PlaybackController 通知列封面解析失敗');
      }
      final lastPlayedId = await ref
          .read(playlistRepositoryProvider)
          .lastPlayedTrackId();
      // 等待期間使用者已自行播放,就不要蓋掉他的佇列。
      if (_playRequests > 0) return;
      _queue = List.unmodifiable(tracks);
      _preloaded = true;
      final lastIndex = lastPlayedId == null
          ? -1
          : tracks.indexWhere((t) => t.trackId == lastPlayedId);
      await _audio.setPlaylist(
        tracks,
        initialIndex: lastIndex < 0 ? 0 : lastIndex,
        artUris: artUris,
      );
    } catch (e, s) {
      // 載入途中使用者自行播放會中斷這次載入,屬預期,佇列已是他的。
      if (_playRequests > 0) return;
      _queue = const [];
      _preloaded = false;
      reportError(e, s, reason: 'PlaybackController 啟動預先載入失敗');
    }
  }

  /// 以整個音樂庫為播放清單，從 [index] 開始播放。回傳是否成功開始播放。
  Future<bool> playLibraryAt(int index) => playTracksAt(_tracks, index);

  /// 回傳是否成功開始播放;[track] 不在音樂庫時為 false。
  Future<bool> playTrack(Track track) async {
    final tracks = _tracks;
    final index = tracks.indexWhere((t) => t.trackId == track.trackId);
    if (index < 0) return false;
    return playLibraryAt(index);
  }

  /// 以指定曲目清單(如某個播放清單)為佇列,從 [index] 開始播放;
  /// 給 [initialPosition] 則從該位置開始(如書籤)。
  ///
  /// 回傳是否成功開始播放;載入途中被下一次載入打斷時為 false(由後來的
  /// 那次負責播放)。起始曲目載入失敗(檔案已不存在、格式不支援、
  /// URI 權限失效等)時以 toast 提示,不往外丟例外——呼叫端多半是 onTap 內
  /// 不 await 的呼叫,丟出去只會變成不帶任何線索的未處理錯誤。
  /// 仍以 fatal 回報,讓它繼續列在 Crashlytics 的 crash,並附上曲目資訊。
  Future<bool> playTracksAt(
    List<Track> tracks,
    int index, {
    Duration? initialPosition,
  }) async {
    if (index < 0 || index >= tracks.length) return false;
    _playRequests++;
    _queue = List.unmodifiable(tracks);
    try {
      await _setPlaylist(tracks, index, initialPosition: initialPosition);
    } on PlayerInterruptedException {
      // 這次載入還沒完成就被下一次載入打斷(連點兩首、停止播放等),不是
      // 載入失敗:不提示、不回報,佇列與播放交給打斷它的那一次。
      return false;
    } catch (e, s) {
      reportError(
        e,
        s,
        reason: 'PlaybackController 載入播放清單失敗',
        information: _loadFailureInfo(tracks, index),
        fatal: true,
      );
      showAppToast(resolveLyricsL10n(ref).playback_load_failed);
      _rescanAfterLoadFailure(e);
      return false;
    }
    // currentIndexStream 只在 index 改變時送出:換了佇列但起始位置和原本
    // 正在播的位置相同(例如連續點兩個清單的同一列)就不會送,這裡補記。
    _recordPlayAt(index);
    _startPlaying();
    return true;
  }

  /// 曲目載入失敗後重新掃描音樂庫:檔案若是在上次掃描後被刪除 / 移走,
  /// 掃完就不再列在曲庫與播放清單。載入被下一次載入打斷([error] 為
  /// 中斷)不是檔案的問題,不掃。已有掃描在跑或未授權時
  /// refreshIfGranted 自己會略過。
  void _rescanAfterLoadFailure(Object error) {
    if (error is PlayerInterruptedException) return;
    if (error is PlatformException && error.code == 'abort') return;
    unawaited(ref.read(musicLibraryProvider.notifier).refreshIfGranted());
  }

  /// 載入失敗時附給 Crashlytics 的線索:起始曲目的 URI、檔案路徑與 trackId,
  /// 用來判斷是檔案不存在、格式不支援還是 URI 權限失效。
  /// 使用者 uid 已由 [bindCrashUserIdentifier] 綁定,不必另外附。
  static List<Object> _loadFailureInfo(List<Track> tracks, int index) {
    final track = tracks[index];
    return [
      'uri=${track.uri}',
      'filePath=${track.filePath}',
      'trackId=${track.trackId}',
      'index=$index',
      'queueLength=${tracks.length}',
    ];
  }

  /// 送進播放器前先決定各曲的通知列封面;封面解析失敗不應擋播放。
  Future<void> _setPlaylist(
    List<Track> tracks,
    int index, {
    Duration? initialPosition,
  }) async {
    var artUris = const <String, Uri>{};
    try {
      artUris = await ref
          .read(notificationArtworkResolverProvider)
          .resolve(tracks);
    } catch (e, s) {
      reportError(e, s, reason: 'PlaybackController 通知列封面解析失敗');
    }
    await _audio.setPlaylist(
      tracks,
      initialIndex: index,
      initialPosition: initialPosition,
      artUris: artUris,
    );
  }

  /// just_audio 的 `play()` 回傳的 Future 要等到「播放完畢／暫停／停止」
  /// 才完成,不是「開始播放」;await 它會把呼叫端卡到整首歌結束
  /// (外部開檔後要接著開播放頁就會卡死)。載入失敗已在 [playTracksAt]
  /// 處理,這裡只需觸發播放並吞掉之後的錯誤。
  void _startPlaying() {
    unawaited(
      _audio.play().catchError(
        (Object e, StackTrace s) =>
            reportError(e, s, reason: 'PlaybackController 播放失敗'),
      ),
    );
  }
}

final playbackControllerProvider = Provider<PlaybackController>(
  (ref) => PlaybackController(ref),
);
