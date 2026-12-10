import 'package:seek_player/features/music_list/models/track.dart';

extension TrackQueryMatch on Track {
  /// 曲名或演出者是否包含 [query];[query] 須已 trim 並轉小寫,
  /// 空字串視為全部符合。
  bool matchesQuery(String query) =>
      query.isEmpty ||
      title.toLowerCase().contains(query) ||
      (artist?.toLowerCase().contains(query) ?? false);
}
