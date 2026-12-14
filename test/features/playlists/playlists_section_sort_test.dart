import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/library/models/collection_sort.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/widgets/playlist_card.dart';
import 'package:seek_player/features/tools/widgets/track_sort_option_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「媒體庫 › 播放清單」區塊的排序:建立時間 / 最近播放 / 名稱。
void main() {
  /// 與 [samplePlaylists] 相同,但 Road trip 在 3/5 播放過。
  List<PlaylistEntity> playlistsWithPlayed() => [
    for (final p in samplePlaylists())
      if (p.id == roadTripId) (p..lastPlayedAt = DateTime(2026, 3, 5)) else p,
  ];

  TestAppData library({
    List<PlaylistEntity>? playlists,
    Map<String, Object> prefs = const {},
  }) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: playlists ?? samplePlaylists(),
    prefs: {librarySectionPrefKey: librarySectionPlaylists, ...prefs},
  );

  List<String> cardNames(WidgetTester tester) => [
    for (final card in tester.widgetList<PlaylistCard>(
      find.byType(PlaylistCard),
    ))
      card.name,
  ];

  Finder option(CollectionSortField field) =>
      find.widgetWithText(TrackSortOptionTile, field.label(l10n));

  Future<void> sortBy(WidgetTester tester, CollectionSortField field) async {
    await tapAndSettle(tester, find.byType(LibrarySortButton));
    await tapAndSettle(tester, option(field));
  }

  /// 系統清單固定的先後。
  final systemNames = [
    l10n.playlist_favorites,
    l10n.playlist_recently_played,
    l10n.playlist_with_lyrics,
    l10n.output_bookmarks,
  ];

  testWidgets('面板列出建立時間 / 最近播放 / 名稱,預設選中建立時間由新到舊', (tester) async {
    await pumpApp(tester, library());

    await tapAndSettle(tester, find.byType(LibrarySortButton));

    for (final field in CollectionSortField.forPlaylists) {
      expect(option(field), findsOneWidget, reason: field.name);
    }
    final timeAdded = tester.widget<TrackSortOptionTile>(
      option(CollectionSortField.timeAdded),
    );
    expect(timeAdded.selected, isTrue);
    expect(timeAdded.descending, isTrue);
  });

  testWidgets('建立時間由舊到新:使用者清單反轉,系統清單仍固定在後', (tester) async {
    final app = await pumpApp(tester, library());

    await sortBy(tester, CollectionSortField.timeAdded);

    expect(cardNames(tester), ['Road trip', 'Workout', ...systemNames]);
    expect(app.prefs.getString(playlistsSortPrefKey), 'timeAdded:asc');
  });

  testWidgets('名稱:系統清單和使用者清單一起依顯示名稱排', (tester) async {
    final app = await pumpApp(tester, library());

    await sortBy(tester, CollectionSortField.name);

    final expected = ['Road trip', 'Workout', ...systemNames]
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    expect(cardNames(tester), expected);
    expect(app.prefs.getString(playlistsSortPrefKey), 'name:asc');
  });

  testWidgets('最近播放:播過的在前,沒播過的維持預設順序', (tester) async {
    await pumpApp(tester, library(playlists: playlistsWithPlayed()));

    await sortBy(tester, CollectionSortField.lastPlayed);

    expect(cardNames(tester), ['Road trip', 'Workout', ...systemNames]);
  });

  testWidgets('最近播放:都沒播過時就是預設順序', (tester) async {
    await pumpApp(tester, library());

    await sortBy(tester, CollectionSortField.lastPlayed);

    expect(cardNames(tester), ['Workout', 'Road trip', ...systemNames]);
  });

  testWidgets('偏好設定已有紀錄時,開啟就照紀錄排', (tester) async {
    await pumpApp(
      tester,
      library(prefs: {playlistsSortPrefKey: 'timeAdded:asc'}),
    );

    expect(cardNames(tester), ['Road trip', 'Workout', ...systemNames]);
  });
}
