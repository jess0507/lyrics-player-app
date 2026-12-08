import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/core/sync/bookmarks_sync.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';

BookmarkEntity _bookmark(String uuid, {String note = '', int id = 0}) =>
    BookmarkEntity()
      ..id = id
      ..uuid = uuid
      ..trackId = 't-$uuid'
      ..title = 'title'
      ..positionMs = 1000
      ..note = note
      ..createdAt = DateTime.fromMillisecondsSinceEpoch(1);

void main() {
  group('mergeBookmarks', () {
    test('以 uuid 對齊:兩邊都有用雲端,只有本機有的保留', () {
      final merged = mergeBookmarks(
        [_bookmark('a', note: 'local'), _bookmark('b', note: 'local only')],
        [_bookmark('a', note: 'remote'), _bookmark('c', note: 'remote only')],
      );

      expect(
        {for (final b in merged) b.uuid: b.note},
        {'a': 'remote', 'b': 'local only', 'c': 'remote only'},
      );
    });

    test('兩台裝置的 Isar id 相同但 uuid 不同:視為不同書籤,都保留', () {
      final merged = mergeBookmarks(
        [_bookmark('local', id: 1)],
        [_bookmark('remote', id: 1)],
      );

      expect(merged.map((b) => b.uuid), unorderedEquals(['local', 'remote']));
    });
  });

  group('decodeBookmarks', () {
    test('doc id 當 uuid,欄位還原', () {
      final decoded = decodeBookmarks([
        (
          'u1',
          {
            'trackId': 'sha',
            'title': 'Song',
            'positionMs': 61000,
            'note': 'chorus',
            'createdAt': 5000,
          },
        ),
      ]).single;

      expect(decoded.uuid, 'u1');
      expect(decoded.trackId, 'sha');
      expect(decoded.title, 'Song');
      expect(decoded.position, const Duration(seconds: 61));
      expect(decoded.note, 'chorus');
      expect(decoded.createdAt.millisecondsSinceEpoch, 5000);
    });

    test('缺欄位給預設值;沒有 trackId 的文件跳過', () {
      final decoded = decodeBookmarks([
        ('u1', {'trackId': 'sha'}),
        ('u2', {'title': 'no track'}),
        ('u3', {'trackId': ''}),
      ]);

      expect(decoded, hasLength(1));
      expect(decoded.single.uuid, 'u1');
      expect(decoded.single.title, '');
      expect(decoded.single.positionMs, 0);
      expect(decoded.single.note, isNull);
    });
  });
}
