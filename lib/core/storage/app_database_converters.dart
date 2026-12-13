import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';

/// DateTime ↔ epoch 微秒(int)。讀出來是本地時區的 DateTime。
///
/// 不用 drift 內建的 DateTime 欄位:預設只存到秒,排序 / 同步比對用的時間
/// 會掉精度。
class EpochMicrosConverter extends TypeConverter<DateTime, int> {
  const EpochMicrosConverter();

  @override
  DateTime fromSql(int fromDb) => DateTime.fromMicrosecondsSinceEpoch(fromDb);

  @override
  int toSql(DateTime value) => value.microsecondsSinceEpoch;
}

/// 有序字串清單 ↔ JSON 陣列文字(播放清單的 trackIds)。
class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List).cast<String>().toList();

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

/// 「最近播放」紀錄清單 ↔ JSON 陣列文字;每筆 `{"t": trackId, "p": 微秒}`。
class RecentlyPlayedListConverter
    extends TypeConverter<List<RecentlyPlayedEntry>, String> {
  const RecentlyPlayedListConverter();

  @override
  List<RecentlyPlayedEntry> fromSql(String fromDb) => [
    for (final e in (jsonDecode(fromDb) as List).cast<Map<String, dynamic>>())
      RecentlyPlayedEntry()
        ..trackId = e['t'] as String
        ..playedAt = DateTime.fromMicrosecondsSinceEpoch(e['p'] as int),
  ];

  @override
  String toSql(List<RecentlyPlayedEntry> value) => jsonEncode([
    for (final e in value)
      {'t': e.trackId, 'p': e.playedAt.microsecondsSinceEpoch},
  ]);
}
