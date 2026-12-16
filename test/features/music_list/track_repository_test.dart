import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;

import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/features/music_list/models/scanned_track.dart';
import 'package:seek_player/features/music_list/services/track_repository.dart';

import '../../helpers/test_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late AppDatabase db;
  late TrackRepository repo;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('track_repository');
    db = openTestDatabase();
    repo = TrackRepository(db);
  });

  Future<int> trackCount() async => (await db.select(db.tracks).get()).length;

  tearDown(() async {
    await db.close();
    await tempDir.delete(recursive: true);
  });

  ScannedTrack scanned(
    String key, {
    String? path,
    int size = 100,
    int modifiedMs = 1,
    String? title,
  }) => ScannedTrack(
    path: path ?? '${tempDir.path}/$key.mp3',
    trackId: key,
    sizeBytes: size,
    modifiedMs: modifiedMs,
    title: title ?? key,
  );

  test('新建時 addedAt / updatedAt 皆有值', () async {
    await repo.upsertAll([scanned('a')]);

    final entity = (await repo.findByTrackId('a'))!;
    expect(entity.title, 'a');
    expect(entity.addedAt, entity.updatedAt);
  });

  test('同 path 重掃:id 與 addedAt 不變,沒變動就不更新 updatedAt', () async {
    await repo.upsertAll([scanned('a')]);
    final first = (await repo.findByTrackId('a'))!;

    await repo.upsertAll([scanned('a')]);
    final again = (await repo.findByTrackId('a'))!;

    expect(again.id, first.id);
    expect(again.addedAt, first.addedAt);
    expect(again.updatedAt, first.updatedAt);
    expect(await trackCount(), 1);
  });

  test('檔案變動:只更新 metadata 與 updatedAt,保留 id / addedAt / 封面', () async {
    await repo.upsertAll([scanned('a')]);
    final first = (await repo.findByTrackId('a'))!;
    await (db.update(db.tracks)..where((t) => t.id.equals(first.id))).write(
      const TracksCompanion(coverImagePath: Value('/covers/a.png')),
    );

    await repo.upsertAll([scanned('a', size: 200, title: 'new title')]);
    final updated = (await repo.findByTrackId('a'))!;

    expect(updated.id, first.id);
    expect(updated.addedAt, first.addedAt);
    expect(updated.sizeBytes, 200);
    expect(updated.title, 'new title');
    expect(updated.coverImagePath, '/covers/a.png');
  });

  test('同一次掃描重複的 path 只留第一筆', () async {
    await repo.upsertAll([
      scanned('a', title: 'first'),
      scanned('a', title: 'second'),
    ]);

    expect(await trackCount(), 1);
    expect((await repo.findByTrackId('a'))!.title, 'first');
  });

  test('沒掃到的曲目不會被刪除', () async {
    await repo.upsertAll([scanned('a'), scanned('b')]);
    await repo.upsertAll([scanned('a')]);

    expect(await repo.findByTrackId('b'), isNotNull);
  });

  test('deleteMissingFiles:刪掉檔案不存在的 entity 並回傳,存在的保留', () async {
    await repo.upsertAll([scanned('a'), scanned('b')]);
    File('${tempDir.path}/a.mp3').writeAsStringSync('x');

    final removed = await repo.deleteMissingFiles();

    expect([for (final e in removed) e.trackId], ['b']);
    expect(await repo.findByTrackId('a'), isNotNull);
    expect(await repo.findByTrackId('b'), isNull);
  });

  test('deleteMissingFiles:keepPaths 內的不檢查檔案、一律保留', () async {
    await repo.upsertAll([scanned('a')]);

    final removed = await repo.deleteMissingFiles(
      keepPaths: {'${tempDir.path}/a.mp3'},
    );

    expect(removed, isEmpty);
    expect(await trackCount(), 1);
  });

  test('deleteMissingFiles:儲存空間整個不見(SD 卡卸載)時保留', () async {
    await repo.upsertAll([
      scanned('a', path: '/storage/0000-NONE/Music/a.mp3'),
    ]);

    expect(await repo.deleteMissingFiles(), isEmpty);
    expect(await trackCount(), 1);
  });

  test('availableTrackIds:要有 entity 且檔案存在', () async {
    final existing = File('${tempDir.path}/a.mp3')..writeAsStringSync('x');
    await repo.upsertAll([
      scanned('a', path: existing.path),
      scanned('gone', path: '${tempDir.path}/gone.mp3'),
    ]);

    expect(await repo.availableTrackIds(['a', 'gone', 'unknown']), {'a'});
  });

  test('內容相同的不同檔案:各一筆 entity、共用 trackId', () async {
    await repo.upsertAll([
      scanned('same', path: '${tempDir.path}/a.mp3'),
      scanned('same', path: '${tempDir.path}/b.mp3'),
    ]);

    expect(await trackCount(), 2);
    expect(await repo.findAllByTrackId('same'), hasLength(2));
  });

  test('findByTrackId 優先回傳檔案存在的那筆', () async {
    final existing = File('${tempDir.path}/b.mp3')..writeAsStringSync('x');
    await repo.upsertAll([
      scanned('same', path: '${tempDir.path}/a.mp3'),
      scanned('same', path: existing.path),
    ]);

    expect((await repo.findByTrackId('same'))!.path, existing.path);
  });

  test('setLyricsSha256 寫到同 trackId 的所有 entity', () async {
    await repo.upsertAll([
      scanned('same', path: '${tempDir.path}/a.mp3'),
      scanned('same', path: '${tempDir.path}/b.mp3'),
    ]);

    await repo.setLyricsSha256('same', 'lyrics-hash');

    expect(
      (await repo.findAllByTrackId('same')).map((e) => e.lyricsSha256),
      everyElement('lyrics-hash'),
    );
  });

  test('檔案內容變了(trackId 不同):同一筆 entity 改成新的 trackId', () async {
    await repo.upsertAll([scanned('old', path: '${tempDir.path}/a.mp3')]);
    final first = (await repo.findByPath('${tempDir.path}/a.mp3'))!;

    await repo.upsertAll([
      scanned('new', path: '${tempDir.path}/a.mp3', size: 200),
    ]);

    final updated = (await repo.findByPath('${tempDir.path}/a.mp3'))!;
    expect(updated.id, first.id);
    expect(updated.trackId, 'new');
    expect(await repo.findAllByTrackId('old'), isEmpty);
  });
}
