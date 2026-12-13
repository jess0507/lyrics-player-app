import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'package:seek_player/core/crash_reporter.dart';
import 'package:seek_player/core/storage/isar_open_diagnostics.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/cover/models/track_cover_entity.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/music_list/models/track_entity.dart';
import 'package:seek_player/features/music_list/models/track_fingerprint_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/models/period_stat_entity.dart';

const _isarName = 'seek_player';

/// 開啟 Isar 資料庫(曲目、歌詞、播放清單、書籤、聆聽統計;使用者設定仍用
/// SharedPreferences)。
///
/// 開啟失敗時先蒐集診斷資訊(kernel 版本、ABI、資料檔狀態)寫進 Crashlytics
/// 自訂金鑰,稍等後重試一次(排除暫時性的鎖檔競爭);仍失敗就把原錯誤拋出,
/// 由上層的全域錯誤處理回報——該筆回報會帶上這裡寫入的金鑰。
Future<Isar> openIsar() async {
  final dir = await getApplicationDocumentsDirectory();
  try {
    return await _open(dir.path);
  } catch (error) {
    final diagnostics = await collectIsarOpenDiagnostics(
      directory: dir.path,
      name: _isarName,
      error: error,
    );
    await setCrashKeys(diagnostics);

    await Future<void>.delayed(const Duration(milliseconds: 500));
    try {
      final isar = await _open(dir.path);
      await setCrashKeys({'isar_open_retry': 'succeeded'});
      // 重試成功不會有 crash 回報,另記一筆非致命事件才看得到這次的診斷。
      reportError(
        error,
        StackTrace.current,
        reason: 'Isar 首次開啟失敗,重試後成功',
        information: [
          for (final e in diagnostics.entries) '${e.key}: ${e.value}',
        ],
      );
      return isar;
    } catch (retryError) {
      await setCrashKeys({
        'isar_open_retry': 'failed: $retryError',
      });
      rethrow;
    }
  }
}

Future<Isar> _open(String directory) {
  return Isar.open(
    [
      DailyTrackStatEntitySchema,
      PeriodStatEntitySchema,
      LyricsEntitySchema,
      PlaylistEntitySchema,
      BookmarkEntitySchema,
      TrackEntitySchema,
      // 以下兩個已由 TrackEntity 取代,schema 仍須保留:Isar 開啟時不在清單
      // 內的 collection 可能被刪除,而跳版升級的使用者仍要靠它們遷移
      // (見 TrackEntityMigration)。遷移完成後資料會被清空,空 collection
      // 幾乎沒有成本。
      TrackCoverEntitySchema,
      TrackFingerprintEntitySchema,
    ],
    directory: directory,
    name: _isarName,
  );
}

/// 於 main() 以 overrideWithValue 注入已開啟的實體。
final isarProvider = Provider<Isar>(
  (ref) => throw UnimplementedError('isarProvider 必須被覆寫'),
);
