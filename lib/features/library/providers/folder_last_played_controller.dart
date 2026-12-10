import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/storage/preferences_service.dart';

/// 各資料夾最近一次「從該資料夾播放曲目」的時間(資料夾路徑 -> 時間),
/// 供資料夾列表的「最近播放」排序用。資料夾由音樂庫衍生、沒有自己的
/// 資料表,所以記在本機 SharedPreferences(JSON:路徑 -> 毫秒),不參與同步。
class FolderLastPlayedController extends Notifier<Map<String, DateTime>> {
  static const _key = 'library.folders.lastPlayed';

  PreferencesService get _prefs => ref.read(preferencesServiceProvider);

  @override
  Map<String, DateTime> build() {
    final stored = _prefs.getString(_key);
    if (stored == null) return const {};
    try {
      final json = jsonDecode(stored);
      if (json is! Map) return const {};
      return {
        for (final MapEntry(:key, :value) in json.entries)
          if (key is String && value is num)
            key: DateTime.fromMillisecondsSinceEpoch(value.toInt()),
      };
    } on FormatException {
      return const {};
    }
  }

  /// 記下「剛從 [path] 這個資料夾播放了曲目」。
  void markPlayed(String path) {
    state = {...state, path: DateTime.now()};
    _prefs.setString(
      _key,
      jsonEncode({
        for (final MapEntry(:key, :value) in state.entries)
          key: value.millisecondsSinceEpoch,
      }),
    );
  }
}

final folderLastPlayedProvider =
    NotifierProvider<FolderLastPlayedController, Map<String, DateTime>>(
      FolderLastPlayedController.new,
    );
