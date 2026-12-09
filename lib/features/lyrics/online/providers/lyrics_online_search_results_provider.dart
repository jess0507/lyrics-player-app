import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/lyrics/online/models/lrclib_result.dart';
import 'package:seek_player/features/lyrics/online/providers/lyrics_online_search_service_provider.dart';

/// 以關鍵字查 LRCLIB 的線上歌詞候選結果(搜尋分頁用)。
/// 參數為關鍵字;離開畫面即釋放,失敗後可 invalidate 重查。
final lyricsOnlineSearchResultsProvider = FutureProvider.autoDispose
    .family<List<LrclibResult>, String>(
      (ref, keyword) =>
          ref.watch(lyricsOnlineSearchServiceProvider).searchByKeyword(keyword),
    );
