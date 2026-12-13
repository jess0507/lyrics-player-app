import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:seek_player/core/storage/app_database_converters.dart';
import 'package:seek_player/core/storage/app_database_tables.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/music_list/models/track_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/models/period_stat_entity.dart';
import 'package:sqlite3/sqlite3.dart' show Database;

part 'app_database.g.dart';

/// 資料庫檔名(app 文件夾下)。
const appDatabaseFileName = 'seek_player.sqlite';

/// 本機資料庫(drift / SQLite):曲目、歌詞、播放清單、書籤、聆聽統計;
/// 使用者設定仍用 SharedPreferences。
@DriftDatabase(
  tables: [
    Tracks,
    TrackLyrics,
    Playlists,
    Bookmarks,
    DailyTrackStats,
    PeriodStats,
    LegacyTrackCovers,
    LegacyTrackFingerprints,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;
}

/// 開啟資料庫。SQL 在 drift 自己的背景 isolate 執行,不卡 UI。
///
/// main isolate 與歌詞背景服務的 isolate(lyricsBackgroundMain)各自呼叫、
/// 各開一條連線到同一個檔案:WAL 讓讀寫互不阻擋,兩邊同時寫入時由
/// busy_timeout 排隊。另一條連線的寫入不會觸發這一邊的 `watch()`,
/// 需要時由收到通知的一方 `markTablesUpdated`(見 LyricsBackgroundRunner)。
///
/// 回傳前先跑一次查詢,讓開檔 / 建表失敗在這裡就拋出。
Future<AppDatabase> openAppDatabase() async {
  final dir = await getApplicationDocumentsDirectory();
  final db = AppDatabase(
    NativeDatabase.createInBackground(
      File(p.join(dir.path, appDatabaseFileName)),
      setup: _configure,
    ),
  );
  await db.customSelect('SELECT 1').get();
  return db;
}

// 會被送進背景 isolate 執行,必須是 top-level function。
void _configure(Database db) {
  db.execute('PRAGMA journal_mode = WAL;');
  db.execute('PRAGMA busy_timeout = 5000;');
}
