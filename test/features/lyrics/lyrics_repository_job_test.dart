import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/preferences_service.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/lyrics/services/lyrics_repository.dart';

import '../../helpers/test_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late LyricsRepository repo;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = openTestDatabase();
    final prefs = await PreferencesService.create();
    repo = LyricsRepository(db, BackupStateStore(prefs));
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> saveLyrics(String trackId, String content) => repo.save(
    LyricsEntity()
      ..trackId = trackId
      ..title = trackId
      ..format = LyricsFormat.txt
      ..source = LyricsSource.manual
      ..content = content
      ..addedAt = DateTime(2026),
  );

  test('beginJob 在沒有歌詞時建立空內容佔位,且不算有歌詞', () async {
    await repo.beginJob('a', jobId: 'job1', title: 'A');

    final entity = (await repo.findByTrackId('a'))!;
    expect(entity.content, isEmpty);
    expect(entity.jobId, 'job1');
    expect(await repo.getAll(), isEmpty);
  });

  test('beginJob 在已有歌詞時只記 jobId,內容不動', () async {
    await saveLyrics('a', 'line');
    await repo.beginJob('a', jobId: 'job1', title: 'A');

    final entity = (await repo.findByTrackId('a'))!;
    expect(entity.content, 'line');
    expect(entity.jobId, 'job1');
  });

  test('clearJob:空內容佔位整筆刪除', () async {
    await repo.beginJob('a', jobId: 'job1', title: 'A');
    await repo.clearJob('a');

    expect(await repo.findByTrackId('a'), isNull);
  });

  test('clearJob:有內容只清 jobId', () async {
    await saveLyrics('a', 'line');
    await repo.beginJob('a', jobId: 'job1', title: 'A');
    await repo.clearJob('a');

    final entity = (await repo.findByTrackId('a'))!;
    expect(entity.content, 'line');
    expect(entity.jobId, isNull);
  });

  test('getAll 只回傳有內容的歌詞', () async {
    await saveLyrics('a', 'line');
    await repo.beginJob('b', jobId: 'job2', title: 'B');

    expect([for (final e in await repo.getAll()) e.trackId], ['a']);
  });
}
