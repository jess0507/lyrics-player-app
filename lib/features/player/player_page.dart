import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/player/providers/current_media_item_provider.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/player/providers/player_full_screen_lyrics_provider.dart';
import 'package:seek_player/features/player/widgets/lyrics_mode_menu.dart';
import 'package:seek_player/features/player/widgets/lyrics_view.dart';
import 'package:seek_player/features/player/widgets/player_artwork_panel.dart';
import 'package:seek_player/features/player/widgets/player_background.dart';
import 'package:seek_player/features/player/widgets/player_controls.dart';
import 'package:seek_player/features/player/widgets/player_dismiss_drag.dart';
import 'package:seek_player/features/player/widgets/player_track_header.dart';
import 'package:seek_player/features/player/widgets/secondary_controls.dart';
import 'package:seek_player/features/player/widgets/seek_bar.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/models/player_default_tab.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';
import 'package:seek_player/shared/widgets/keyboard_overlay_scope.dart';
import 'package:seek_player/shared/widgets/marquee_text.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

class PlayerPage extends ConsumerWidget {
  const PlayerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    // 確保背景統計 / 監聽器已啟動。
    ref.watch(playbackControllerProvider);
    final audio = ref.watch(audioPlayerServiceProvider);

    // 目前曲目與「是否滿版歌詞」都在 provider 算好:只有換歌、切換分頁或
    // 歌詞有無改變時才重建,佇列 / 隨機 / 循環模式變動不會重建整個播放頁。
    final MediaItem? mediaItem = ref
        .watch(currentMediaItemProvider)
        .valueOrNull;
    final hasTrack = mediaItem != null;
    final defaultTab = ref.watch(
      settingsControllerProvider.select((s) => s.playerDefaultTab),
    );
    final showLyrics = hasTrack && ref.watch(playerFullScreenLyricsProvider);

    final title = mediaItem?.title ?? l10n.player_nothing_playing;
    final artist = mediaItem?.artist ?? '';

    // 鍵盤只服務覆蓋其上的 bottom sheet / dialog(線上搜尋歌詞、新增書籤),
    // 播放頁本身不隨鍵盤變動。
    return KeyboardOverlayScope(
      // 往下拖曳整頁收回成 mini player(歌詞等可捲動區域不受影響)。
      child: PlayerDismissDrag(
        onDismissed: () => logAnalyticsAction(PlayerAction.closePlayer),
        child: PlayerBackground(
          trackId: mediaItem?.id,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              centerTitle: true,
              // 置中的跑馬燈標題保留與兩側按鈕的間距(主題已將其歸零)。
              titleSpacing: NavigationToolbar.kMiddleSpacing,
              // 左上往下的箭頭:點擊收回成 mini player。
              leading: IconButton(
                // 與「更多」等輔助按鈕同為偏淡的灰。
                color: Theme.of(context).colorScheme.outline,
                icon: SvgIcon(Assets.icon.arrowDown),
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: () {
                  logAnalyticsAction(PlayerAction.closePlayer);
                  Navigator.of(context).pop();
                },
              ),
              // 只有滿版歌詞在頂欄顯示曲名 / 演出者(過長時跑馬燈滾動);
              // 一般版面的曲名在封面下方([PlayerTrackHeader])。
              title: !showLyrics
                  ? null
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MarqueeText(
                          title,
                          // 不沿用主題的頂欄大字級,兩行曲名 / 演出者需較小字。
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        if (artist.isNotEmpty)
                          Text(
                            artist,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                          ),
                      ],
                    ),
              // 歌詞模式下,操作選單(含次控制列功能與關閉歌詞)移到右上角。
              actions: [
                if (showLyrics)
                  LyricsModeMenu(
                    audio: audio,
                    trackId: mediaItem.id,
                    title: mediaItem.title,
                  ),
              ],
            ),
            // 頂部由 AppBar 處理;
            // 底部 / 左右系統列留白交給 SafeArea(top: false)。
            body: SafeArea(
              top: false,
              child: showLyrics
                  ? _LyricsLayout(
                      audio: audio,
                      trackId: mediaItem.id,
                      title: mediaItem.title,
                    )
                  : _PlayerLayout(
                      audio: audio,
                      hasTrack: hasTrack,
                      trackId: mediaItem?.id,
                      title: mediaItem?.title,
                      displayTitle: title,
                      artist: artist,
                      initialTab: defaultTab,
                      onShowLyrics: hasTrack
                          ? () {
                              logAnalyticsAction(PlayerAction.fullScreenLyrics);
                              ref
                                  .read(settingsControllerProvider.notifier)
                                  .setPlayerDefaultTab(
                                    PlayerDefaultTab.fullScreenLyrics,
                                  );
                            }
                          : null,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 一般播放版面:封面 / 歌詞 PageView、曲名列、進度條、主控制列、次控制列。
/// 持有封面面板的 [PageController],讓次控制列的歌詞按鈕也能切到歌詞頁;
/// 起始頁由 [initialTab] 決定(內嵌歌詞分頁 → 第二頁,其餘 → 封面)。
class _PlayerLayout extends StatefulWidget {
  const _PlayerLayout({
    required this.audio,
    required this.hasTrack,
    required this.trackId,
    required this.title,
    required this.displayTitle,
    required this.artist,
    required this.initialTab,
    required this.onShowLyrics,
  });

  final AudioPlayerService audio;
  final bool hasTrack;
  final String? trackId;
  final String? title;

  /// 顯示用的曲名(無曲目時為「未播放」提示)與演出者。
  final String displayTitle;
  final String artist;
  final PlayerDefaultTab initialTab;
  final VoidCallback? onShowLyrics;

  @override
  State<_PlayerLayout> createState() => _PlayerLayoutState();
}

class _PlayerLayoutState extends State<_PlayerLayout> {
  late final _pageController = PageController(
    initialPage: widget.initialTab == PlayerDefaultTab.embeddedLyrics ? 1 : 0,
  );

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      // 多出來的高度平均分給進度條、主控制列、次控制列這三列的上方。
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 封面與曲名只佔自身需要的高度;高度不足時由封面縮小讓位。
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: PlayerArtworkPanel(
                    active: widget.hasTrack,
                    controller: _pageController,
                    trackId: widget.trackId,
                    title: widget.title,
                    onShowLyrics: widget.onShowLyrics,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              PlayerTrackHeader(
                audio: widget.audio,
                enabled: widget.hasTrack,
                displayTitle: widget.displayTitle,
                artist: widget.artist,
                trackId: widget.trackId,
                title: widget.title,
              ),
            ],
          ),
        ),
        SeekBar(audio: widget.audio, enabled: widget.hasTrack),
        PlayerControls(audio: widget.audio, enabled: widget.hasTrack),
        SecondaryControls(
          audio: widget.audio,
          enabled: widget.hasTrack,
          trackId: widget.trackId,
          title: widget.title,
          onShowLyricsPage: _showLyricsPage,
        ),
      ],
    );
  }

  /// 次控制列歌詞按鈕:把封面面板切到歌詞頁。已經在歌詞頁(或面板尚未
  /// 掛上)而沒有切換時回傳 false,由歌詞按鈕改開製作 / 編輯歌詞入口。
  bool _showLyricsPage() {
    if (!_pageController.hasClients) return false;
    if (_pageController.page?.round() == 1) return false;
    _pageController.animateToPage(
      1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    return true;
  }
}

/// 歌詞滿版版面:上方歌詞佔滿剩餘空間,底部僅保留進度條與主控制列。
class _LyricsLayout extends StatelessWidget {
  const _LyricsLayout({
    required this.audio,
    required this.trackId,
    required this.title,
  });

  final AudioPlayerService audio;
  final String trackId;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: LyricsView(trackId: trackId, title: title),
        ),
        const SizedBox(height: 16),
        SeekBar(audio: audio, enabled: true),
        const SizedBox(height: 4),
        PlayerControls(audio: audio, enabled: true),
        const SizedBox(height: 12),
      ],
    );
  }
}
