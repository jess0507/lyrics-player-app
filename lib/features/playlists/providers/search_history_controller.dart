import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/storage/preferences_service.dart';

/// 搜尋分頁的搜尋紀錄:最近搜過的關鍵字,新的在前,持久化於本機
/// SharedPreferences。只留最近 [_maxEntries] 筆,重複的關鍵字(不分大小寫)
/// 移到最前面而不是再記一筆。
class SearchHistoryController extends Notifier<List<String>> {
  static const _key = 'search.history';
  static const _maxEntries = 10;

  PreferencesService get _prefs => ref.read(preferencesServiceProvider);

  @override
  List<String> build() => _prefs.getStringList(_key) ?? const [];

  /// 記下一筆關鍵字;空白字串不記。
  void add(String query) {
    final keyword = query.trim();
    if (keyword.isEmpty) return;
    final lower = keyword.toLowerCase();
    final next = [
      keyword,
      for (final item in state)
        if (item.toLowerCase() != lower) item,
    ];
    state = next.length > _maxEntries ? next.sublist(0, _maxEntries) : next;
    _prefs.setStringList(_key, state);
  }

  /// 清除全部搜尋紀錄。
  void clear() {
    state = const [];
    _prefs.remove(_key);
  }
}

final searchHistoryProvider =
    NotifierProvider<SearchHistoryController, List<String>>(
      SearchHistoryController.new,
    );
