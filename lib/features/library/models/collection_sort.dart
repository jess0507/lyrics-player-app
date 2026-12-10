import 'package:seek_player/l10n/app_localizations.dart';

/// 「媒體庫」的播放清單 / 資料夾清單(一列是一組曲目,而非單一曲目)的排序欄位。
enum CollectionSortField {
  /// 播放清單為建立時間;資料夾為其中最新一首的加入時間。
  timeAdded,

  /// 最近一次從這個播放清單 / 資料夾播放曲目的時間;沒播過的視為最舊。
  lastPlayed,
  name,

  /// 曲目數。
  trackCount;

  /// 播放清單可選的欄位。
  static const forPlaylists = [timeAdded, lastPlayed, name];

  /// 資料夾可選的欄位。
  static const forFolders = [timeAdded, lastPlayed, name, trackCount];

  /// 選到這個欄位時預設的方向:名稱為 A 到 Z,其餘為遞減(最新 / 最多)。
  bool get defaultDescending => this != name;

  String label(AppLocalizations l10n) => switch (this) {
    timeAdded => l10n.tools_sort_time_added,
    lastPlayed => l10n.tools_sort_last_played,
    name => l10n.library_sort_name,
    trackCount => l10n.library_sort_track_count,
  };

  /// 依欄位語意給「遞減 / 遞增」的顯示文字(例如時間是新到舊、名稱是 Z 到 A)。
  String orderLabel(AppLocalizations l10n, {required bool descending}) =>
      switch (this) {
        timeAdded || lastPlayed =>
          descending ? l10n.tools_sort_new_to_old : l10n.tools_sort_old_to_new,
        name => descending ? l10n.tools_sort_z_to_a : l10n.tools_sort_a_to_z,
        trackCount =>
          descending
              ? l10n.tools_sort_most_to_least
              : l10n.tools_sort_least_to_most,
      };
}

/// 播放清單 / 資料夾清單的排序設定:欄位 + 方向。
class CollectionSort {
  const CollectionSort({required this.field, required this.descending});

  /// 播放清單的預設:建立時間由新到舊。
  static const playlistsDefault = CollectionSort(
    field: CollectionSortField.timeAdded,
    descending: true,
  );

  /// 資料夾的預設:名稱 A 到 Z。
  static const foldersDefault = CollectionSort(
    field: CollectionSortField.name,
    descending: false,
  );

  static const _descending = 'desc';
  static const _ascending = 'asc';

  final CollectionSortField field;
  final bool descending;

  /// 持久化用的字串,格式為「欄位名稱:asc|desc」。
  String get stored => '${field.name}:${descending ? _descending : _ascending}';

  /// 由 [stored] 的字串還原;缺值、毀損,或欄位不在 [allowed] 內時回 [fallback],
  /// 方向缺值時用欄位的預設方向。
  factory CollectionSort.fromStored(
    String? stored, {
    required List<CollectionSortField> allowed,
    required CollectionSort fallback,
  }) {
    if (stored == null) return fallback;
    final i = stored.lastIndexOf(':');
    final fieldName = i < 0 ? stored : stored.substring(0, i);
    final field = allowed.where((f) => f.name == fieldName).firstOrNull;
    if (field == null) return fallback;
    return CollectionSort(
      field: field,
      descending: switch (i < 0 ? null : stored.substring(i + 1)) {
        _descending => true,
        _ascending => false,
        _ => field.defaultDescending,
      },
    );
  }

  /// 回傳排序後的新清單;各欄位的值由呼叫端提供,缺時間的視為最舊。
  /// 值相同的項目維持 [items] 原本的先後。
  List<T> apply<T>(
    List<T> items, {
    required DateTime? Function(T item) timeAdded,
    required DateTime? Function(T item) lastPlayed,
    required String Function(T item) name,
    required int Function(T item) trackCount,
  }) {
    int compare(T a, T b) => switch (field) {
      CollectionSortField.timeAdded =>
        (timeAdded(a)?.millisecondsSinceEpoch ?? 0).compareTo(
          timeAdded(b)?.millisecondsSinceEpoch ?? 0,
        ),
      CollectionSortField.lastPlayed =>
        (lastPlayed(a)?.millisecondsSinceEpoch ?? 0).compareTo(
          lastPlayed(b)?.millisecondsSinceEpoch ?? 0,
        ),
      CollectionSortField.name => name(
        a,
      ).toLowerCase().compareTo(name(b).toLowerCase()),
      CollectionSortField.trackCount => trackCount(a).compareTo(trackCount(b)),
    };
    // List.sort 不保證穩定,帶原本的位置當最後的比較依據。
    final indexed = [for (var i = 0; i < items.length; i++) (i, items[i])];
    indexed.sort((a, b) {
      final diff = descending ? compare(b.$2, a.$2) : compare(a.$2, b.$2);
      return diff != 0 ? diff : a.$1.compareTo(b.$1);
    });
    return [for (final entry in indexed) entry.$2];
  }
}
