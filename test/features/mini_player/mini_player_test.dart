import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';

import 'package:seek_player/features/mini_player/mini_player.dart';
import 'package:seek_player/features/mini_player/widgets/mini_play_pause_button.dart';
import 'package:seek_player/features/mini_player/widgets/mini_play_pause_icon.dart';
import 'package:seek_player/features/mini_player/widgets/mini_position_text.dart';
import 'package:seek_player/features/mini_player/widgets/mini_progress_ring.dart';
import 'package:seek_player/features/mini_player/widgets/swipe_track_area.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/shared/format.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 底部導覽列上方的 mini player:什麼時候出現、顯示什麼、各個操作做什麼。
/// (全螢幕播放頁本身另外測;這裡只驗證「有沒有要求開啟」。)
///
/// 大多數案例開在「工具」分頁:那一頁沒有曲目列,播放中也不會有跳動的指示器
/// 讓畫面永遠靜不下來。
void main() {
  const tools = '/tools';

  TestAppData playing(
    Track track, {
    bool playing = false,
    ProcessingState processingState = ProcessingState.ready,
    Duration position = Duration.zero,
  }) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    nowPlaying: track,
    playing: playing,
    processingState: processingState,
    position: position,
  );

  /// mini player 裡的 [matching]。
  Finder inMiniPlayer(Finder matching) =>
      find.descendant(of: find.byType(MiniPlayer), matching: matching);

  /// mini player 有沒有畫出內容(沒有曲目時元件還在,但是空的)。
  Finder miniPlayerBody() => inMiniPlayer(find.byType(SwipeTrackArea));

  Finder playPauseButton() => inMiniPlayer(find.byType(IconButton));

  /// 播放鍵中央目前是不是暫停圖示(= 正在播放)。
  bool showsPauseIcon(WidgetTester tester) => tester
      .widget<MiniPlayPauseIcon>(inMiniPlayer(find.byType(MiniPlayPauseIcon)))
      .playing;

  group('顯示', () {
    testWidgets('沒有播放任何曲目時不顯示', (tester) async {
      await pumpApp(tester, TestAppData(tracks: sampleTracks), location: tools);

      expect(find.byType(MiniPlayer), findsOneWidget);
      expect(miniPlayerBody(), findsNothing);
      expect(find.byType(MiniPlayPauseButton), findsNothing);
    });

    testWidgets('有曲目時顯示曲名與歌手', (tester) async {
      await pumpApp(tester, playing(trackAlpha), location: tools);

      expect(miniPlayerBody(), findsOneWidget);
      expect(inMiniPlayer(find.text('Alpha')), findsOneWidget);
      expect(inMiniPlayer(find.text('Zed')), findsOneWidget);
    });

    testWidgets('沒有歌手的曲目只顯示曲名', (tester) async {
      await pumpApp(tester, playing(trackBravo), location: tools);

      expect(inMiniPlayer(find.text('Bravo')), findsOneWidget);
      // 曲名 + 播放位置,沒有第三段文字。
      expect(
        inMiniPlayer(find.byType(Text)).evaluate().length,
        lessThanOrEqualTo(2),
      );
    });

    testWidgets('各分頁都看得到', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);

      for (final location in ['/library', '/search', '/profile']) {
        app.router.go(location);
        await tester.pumpAndSettle();
        expect(
          inMiniPlayer(find.text('Alpha')),
          findsOneWidget,
          reason: location,
        );
      }
    });

    testWidgets('全螢幕的子頁(設定)蓋過 mini player', (tester) async {
      await pumpApp(tester, playing(trackAlpha), location: '/profile/settings');

      expect(miniPlayerBody(), findsNothing);
    });

    testWidgets('換歌時跟著換成新的曲名與歌手', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);

      app.setNowPlaying(trackCharlie);
      await tester.pumpAndSettle();

      expect(inMiniPlayer(find.text('Charlie')), findsOneWidget);
      expect(inMiniPlayer(find.text('Yan')), findsOneWidget);
      expect(inMiniPlayer(find.text('Alpha')), findsNothing);
    });

    testWidgets('開始播放第一首歌時才出現', (tester) async {
      final app = await pumpApp(
        tester,
        TestAppData(tracks: sampleTracks),
        location: tools,
      );
      expect(miniPlayerBody(), findsNothing);

      app.setNowPlaying(trackAlpha);
      await tester.pumpAndSettle();

      expect(inMiniPlayer(find.text('Alpha')), findsOneWidget);
    });

    testWidgets('播放器清空後消失', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);

      app.setNowPlaying(null);
      await tester.pumpAndSettle();

      expect(miniPlayerBody(), findsNothing);
    });
  });

  group('播放位置', () {
    testWidgets('顯示目前的播放位置', (tester) async {
      await pumpApp(
        tester,
        playing(trackAlpha, position: const Duration(seconds: 65)),
        location: tools,
      );

      expect(
        find.descendant(
          of: find.byType(MiniPositionText),
          matching: find.text(formatDuration(const Duration(seconds: 65))),
        ),
        findsOneWidget,
      );
    });

    testWidgets('進度環反映播放到整首歌的哪裡', (tester) async {
      // Alpha 長 200 秒,播到 50 秒是四分之一。
      await pumpApp(
        tester,
        playing(trackAlpha, position: const Duration(seconds: 50)),
        location: tools,
      );

      final ring = tester.widget<CircularProgressIndicator>(
        find.descendant(
          of: find.byType(MiniProgressRing),
          matching: find.byType(CircularProgressIndicator),
        ),
      );
      expect(ring.value, 0.25);
    });

    testWidgets('不知道時長的曲目,進度環停在 0', (tester) async {
      await pumpApp(
        tester,
        playing(trackDelta, position: const Duration(seconds: 50)),
        location: tools,
      );

      final ring = tester.widget<CircularProgressIndicator>(
        find.descendant(
          of: find.byType(MiniProgressRing),
          matching: find.byType(CircularProgressIndicator),
        ),
      );
      expect(ring.value, 0);
    });

    testWidgets('播放進度前進時跟著更新', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);

      app.audio.setPosition(const Duration(seconds: 100));
      await tester.pumpAndSettle();

      expect(
        inMiniPlayer(find.text(formatDuration(const Duration(seconds: 100)))),
        findsOneWidget,
      );
    });
  });

  group('播放 / 暫停', () {
    testWidgets('暫停中顯示播放圖示;點了開始播放,圖示換成暫停', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);
      expect(showsPauseIcon(tester), isFalse);
      expect(
        tester.widget<IconButton>(playPauseButton()).tooltip,
        l10n.player_play,
      );

      await tapAndSettle(tester, playPauseButton());

      expect(app.audio.playCount, 1);
      expect(app.audio.pauseCount, 0);
      expect(showsPauseIcon(tester), isTrue);
      expect(
        tester.widget<IconButton>(playPauseButton()).tooltip,
        l10n.player_pause,
      );
    });

    testWidgets('播放中顯示暫停圖示;點了暫停', (tester) async {
      final app = await pumpApp(
        tester,
        playing(trackAlpha, playing: true),
        location: tools,
      );
      expect(showsPauseIcon(tester), isTrue);

      await tapAndSettle(tester, playPauseButton());

      expect(app.audio.pauseCount, 1);
      expect(app.audio.playCount, 0);
      expect(showsPauseIcon(tester), isFalse);
    });

    testWidgets('點播放鍵不會展開播放頁', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);

      await tapAndSettle(tester, playPauseButton());

      expect(app.playerPage.openCount, 0);
    });

    testWidgets('載入來源時播放鍵換成轉圈,點了沒有作用', (tester) async {
      // 轉圈的動畫不會停,不能等畫面靜止。
      final app = await pumpApp(
        tester,
        playing(trackAlpha, processingState: ProcessingState.loading),
        location: tools,
        settle: false,
      );
      await tester.pump(const Duration(milliseconds: 500));

      expect(playPauseButton(), findsNothing);
      final ring = tester.widget<MiniProgressRing>(
        inMiniPlayer(find.byType(MiniProgressRing)),
      );
      expect(ring.indeterminate, isTrue);

      await tester.tap(find.byType(MiniPlayPauseButton));
      await tester.pump();

      expect(app.audio.playCount, 0);
      expect(app.audio.pauseCount, 0);
      expect(app.playerPage.openCount, 0);
    });
  });

  group('展開播放頁', () {
    testWidgets('點曲名區域要求開啟播放頁', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);

      await tapAndSettle(tester, inMiniPlayer(find.text('Alpha')));

      expect(app.playerPage.openCount, 1);
      // 只是展開,不影響播放。
      expect(app.audio.playCount, 0);
      expect(app.audio.nextCount, 0);
    });
  });

  group('滑動切歌', () {
    testWidgets('曲名區域往左甩:下一首', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);

      await tester.fling(miniPlayerBody(), const Offset(-150, 0), 1000);
      await tester.pumpAndSettle();

      expect(app.audio.nextCount, 1);
      expect(app.audio.previousCount, 0);
      expect(app.playerPage.openCount, 0);
    });

    testWidgets('曲名區域往右甩:上一首', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);

      await tester.fling(miniPlayerBody(), const Offset(150, 0), 1000);
      await tester.pumpAndSettle();

      expect(app.audio.previousCount, 1);
      expect(app.audio.nextCount, 0);
    });

    testWidgets('慢慢拖一小段就放開:彈回原位,不切歌', (tester) async {
      final app = await pumpApp(tester, playing(trackAlpha), location: tools);

      await tester.timedDrag(
        miniPlayerBody(),
        const Offset(-30, 0),
        const Duration(seconds: 1),
      );
      await tester.pumpAndSettle();

      expect(app.audio.nextCount, 0);
      expect(app.audio.previousCount, 0);
      expect(inMiniPlayer(find.text('Alpha')), findsOneWidget);
    });
  });

  group('和曲目清單一起', () {
    testWidgets('媒體庫的歌曲清單上方疊著 mini player,暫停時畫面可以靜止', (tester) async {
      await pumpApp(tester, playing(trackAlpha), location: '/library');

      expect(inMiniPlayer(find.text('Alpha')), findsOneWidget);
      // 清單本身也列著同一首歌。
      expect(trackTitles(tester), contains('Alpha'));
    });
  });
}
