import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/tools/models/track_file_stat.dart';
import 'package:seek_player/features/tools/models/track_play_stat.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 曲目清單的排序欄位。沒有清單順序的清單用 [defaults],播放清單用
/// [forPlaylist]。
enum TrackSortField {
  /// 維持來源清單的順序(播放清單的自訂順序);不分方向。
  custom,
  timeAdded,

  /// 最近一次播放的時間;沒播過的視為最舊。
  lastPlayed,
  playCount,
  name,
  duration;

  /// 一般曲目清單可選的欄位。
  static const defaults = [timeAdded, lastPlayed, playCount, name, duration];

  /// 播放清單可選的欄位:與一般曲目清單相同,再加上清單順序。
  static const forPlaylist = [...defaults, custom];

  /// 選到這個欄位時預設的方向:名稱為 A 到 Z,其餘為遞減(最新 / 最多 / 最長)。
  bool get defaultDescending => this != name;

  String label(AppLocalizations l10n) => switch (this) {
    custom => l10n.tools_sort_custom,
    timeAdded => l10n.tools_sort_time_added,
    lastPlayed => l10n.tools_sort_last_played,
    playCount => l10n.tools_sort_play_count,
    name => l10n.tools_sort_name,
    duration => l10n.tools_sort_duration,
  };

  /// 依欄位語意給「遞減 / 遞增」的顯示文字(例如時間是新到舊、名稱是 Z 到 A)。
  String orderLabel(AppLocalizations l10n, {required bool descending}) =>
      switch (this) {
        // custom 不分方向。
        custom => '',
        timeAdded || lastPlayed =>
          descending ? l10n.tools_sort_new_to_old : l10n.tools_sort_old_to_new,
        name => descending ? l10n.tools_sort_z_to_a : l10n.tools_sort_a_to_z,
        duration =>
          descending
              ? l10n.tools_sort_large_to_small
              : l10n.tools_sort_small_to_large,
        playCount =>
          descending
              ? l10n.tools_sort_most_to_least
              : l10n.tools_sort_least_to_most,
      };
}

/// 排序設定:欄位 + 方向。預設依加入時間由新到舊。
class TrackSort {
  const TrackSort({
    this.field = TrackSortField.timeAdded,
    this.descending = true,
  });

  final TrackSortField field;
  final bool descending;

  /// 由持久化 / 同步的欄位名稱與方向還原。欄位缺值、未知,或是
  /// [TrackSortField.custom] 但 [allowCustom] 為 false(只有播放清單才有清單
  /// 順序)時回傳 [fallback] — 舊版存下、已移除的欄位(大小)也是;
  /// 方向缺值時用欄位的預設方向。
  factory TrackSort.fromStored(
    String? fieldName,
    bool? descending, {
    TrackSort fallback = const TrackSort(),
    bool allowCustom = false,
  }) {
    final field = TrackSortField.values
        .where(
          (f) =>
              f.name == fieldName &&
              (allowCustom || f != TrackSortField.custom),
        )
        .firstOrNull;
    if (field == null) return fallback;
    return TrackSort(
      field: field,
      descending: descending ?? field.defaultDescending,
    );
  }

  /// 回傳排序後的新清單;缺 stat / 時長 / 播放紀錄的曲目視為最小值。
  /// 值相同的曲目(例如都沒播過)維持 [tracks] 原本的先後。
  List<Track> apply(
    List<Track> tracks,
    Map<String, TrackFileStat> stats,
    Map<String, TrackPlayStat> plays,
  ) {
    if (field == TrackSortField.custom) return [...tracks];
    int compare(Track a, Track b) => switch (field) {
      TrackSortField.custom => 0,
      TrackSortField.timeAdded =>
        (stats[a.filePath]?.modified.millisecondsSinceEpoch ?? 0).compareTo(
          stats[b.filePath]?.modified.millisecondsSinceEpoch ?? 0,
        ),
      TrackSortField.lastPlayed =>
        (plays[a.trackId]?.lastPlayed?.millisecondsSinceEpoch ?? 0).compareTo(
          plays[b.trackId]?.lastPlayed?.millisecondsSinceEpoch ?? 0,
        ),
      TrackSortField.name => a.title.toLowerCase().compareTo(
        b.title.toLowerCase(),
      ),
      TrackSortField.duration => (a.durationMs ?? 0).compareTo(
        b.durationMs ?? 0,
      ),
      TrackSortField.playCount => (plays[a.trackId]?.playCount ?? 0).compareTo(
        plays[b.trackId]?.playCount ?? 0,
      ),
    };
    // List.sort 不保證穩定(超過 32 筆會打亂同值的項目),帶原本的位置當
    // 最後的比較依據。
    final indexed = [for (var i = 0; i < tracks.length; i++) (i, tracks[i])];
    indexed.sort((a, b) {
      final diff = descending ? compare(b.$2, a.$2) : compare(a.$2, b.$2);
      return diff != 0 ? diff : a.$1.compareTo(b.$1);
    });
    return [for (final entry in indexed) entry.$2];
  }
}
