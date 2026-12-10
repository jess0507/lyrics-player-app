import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/lyrics/providers/track_lyrics_provider.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/player/widgets/play_mode_button.dart';
import 'package:seek_player/features/player/widgets/player_menu_action.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/sheet_header.dart';

/// 預設播放速度,用來判斷是否以選取色顯示。
const double _kDefaultSpeed = 1.0;

/// 選單 sheet 最高佔螢幕高度的比例,上方保留空間不滿版。
const double _kMaxHeightFactor = 0.75;

/// 項目名稱太長時,整份選單字級最多縮到原本的這個比例;再放不下才截斷。
const double _kMinLabelScale = 0.8;

/// 預留給列尾狀態文字(速度倍率、快進秒數)的寬度。
const double _kTrailingReserve = 48;

/// 以 bottom sheet 開啟播放頁的「更多」選單(項目多,popup 會太長)。
///
/// [lyricsMode] 為歌詞滿版右上角的選單:另外補上滿版模式看不到的次控制列
/// 功能(播放模式、分享)與最上方的「退出滿版歌詞」,見 [PlayerMenuAction]。
void showPlayerMenuSheet(
  BuildContext context,
  WidgetRef ref, {
  required AudioPlayerService audio,
  String? trackId,
  String? title,
  bool lyricsMode = false,
}) {
  showModalBottomSheet<void>(
    context: context,
    // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
    useRootNavigator: true,
    showDragHandle: true,
    // 解除預設最大高度(螢幕 9/16),依內容撐高;但最多到螢幕的 [_kMaxHeightFactor],
    // 上方留出空間不滿版,超出時在 sheet 內捲動。
    isScrollControlled: true,
    useSafeArea: true,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.sizeOf(context).height * _kMaxHeightFactor,
    ),
    builder: (sheetContext) => _PlayerMenuSheet(
      parentContext: context,
      parentRef: ref,
      audio: audio,
      trackId: trackId,
      title: title ?? '',
      lyricsMode: lyricsMode,
    ),
  );
}

class _PlayerMenuSheet extends ConsumerWidget {
  const _PlayerMenuSheet({
    required this.parentContext,
    required this.parentRef,
    required this.audio,
    required this.title,
    required this.lyricsMode,
    this.trackId,
  });

  /// 呼叫端(選單按鈕)的 context 與 ref,用來開啟後續面板,生命週期不隨本表單結束。
  final BuildContext parentContext;
  final WidgetRef parentRef;

  final AudioPlayerService audio;
  final String title;
  final String? trackId;
  final bool lyricsMode;

  AnalyticsSource get _source =>
      lyricsMode ? AnalyticsSource.lyricsMenu : AnalyticsSource.moreMenu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 書籤、加入播放清單、分享都需要音樂庫內的曲目,對應不到時不提供。
    final id = trackId;
    final tracks = ref.watch(musicLibraryProvider).valueOrNull ?? const [];
    final track = id == null
        ? null
        : tracks.where((t) => t.trackId == id).firstOrNull;
    final hasLyrics =
        id != null &&
        (ref.watch(trackLyricsProvider(id)).valueOrNull?.isNotEmpty ?? false);

    final actions = [
      for (final action in PlayerMenuAction.values)
        if (action.isVisible(
          track: track,
          trackId: id,
          hasLyrics: hasLyrics,
          lyricsMode: lyricsMode,
        ))
          action,
    ];

    void onTap(PlayerMenuAction action) {
      logAnalyticsAction(
        PlayerAction.menuSelect,
        source: _source,
        option: action,
      );
      // 一般項目先關閉選單,再以呼叫端 context/ref 執行對應動作。
      if (!action.keepsMenuOpen) Navigator.of(context).pop();
      action.run(
        parentContext,
        parentRef,
        audio: audio,
        source: _source,
        track: track,
        trackId: trackId,
        title: title,
      );
    }

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final fontSize = _labelFontSize(
            context,
            actions,
            constraints.maxWidth,
          );
          return _ScrollableMenu(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (index, action) in actions.indexed) ...[
                  if (index > 0 && actions[index - 1].section != action.section)
                    const SheetDivider(height: 8),
                  _buildTile(
                    context,
                    ref,
                    action,
                    () => onTap(action),
                    fontSize,
                  ),
                ],
                // 底部留白比照排序表單。
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  /// 整份選單共用的文字字級:所有項目名稱都放得下就回 null(用預設字級);
  /// 有名稱太長(多半是譯文較長的語系)時,依最擠的那一列等比例縮小,
  /// 最多縮到 [_kMinLabelScale]。
  ///
  /// 各列用同一個字級而不是各自縮放,選單才不會一列大一列小。播放模式的
  /// 名稱會隨狀態切換,所以把每種模式都量進去,切換時字級不會跳動。
  double? _labelFontSize(
    BuildContext context,
    List<PlayerMenuAction> actions,
    double sheetWidth,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final base = Theme.of(
      context,
    ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500);
    final baseSize = base?.fontSize;
    if (base == null || baseSize == null) return null;
    final textScaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);

    var scale = 1.0;
    for (final action in actions) {
      final hasTrailing =
          action == PlayerMenuAction.speed ||
          action == PlayerMenuAction.seekStep;
      final available =
          sheetWidth -
          SheetActionTile.kLabelInset -
          (hasTrailing ? SheetActionTile.kTrailingGap + _kTrailingReserve : 0);
      final labels = action == PlayerMenuAction.playMode
          ? [for (final mode in PlayMode.values) playModeLabel(l10n, mode)]
          : [action.label(l10n)];
      for (final label in labels) {
        final painter = TextPainter(
          text: TextSpan(text: label, style: base),
          textDirection: direction,
          textScaler: textScaler,
          maxLines: 1,
        )..layout();
        final width = painter.width;
        painter.dispose();
        if (width > available && width > 0) {
          final needed = available / width;
          if (needed < scale) scale = needed;
        }
      }
    }
    if (scale >= 1.0) return null;
    return baseSize * scale.clamp(_kMinLabelScale, 1.0);
  }

  /// 選單列;播放模式、速度、快進退秒數會顯示目前狀態,非預設值時上色。
  Widget _buildTile(
    BuildContext context,
    WidgetRef ref,
    PlayerMenuAction action,
    VoidCallback onTap,
    double? fontSize,
  ) {
    final l10n = AppLocalizations.of(context)!;
    switch (action) {
      case PlayerMenuAction.playMode:
        return StreamBuilder<PlayMode>(
          stream: audio.playModeStream,
          initialData: audio.playMode,
          builder: (context, snapshot) {
            final mode = snapshot.data ?? PlayMode.repeatAll;
            return _MenuTile(
              icon: playModeIcon(mode),
              label: playModeLabel(l10n, mode),
              selected: mode != PlayMode.sequential,
              fontSize: fontSize,
              onTap: onTap,
            );
          },
        );
      case PlayerMenuAction.speed:
        return StreamBuilder<double>(
          stream: audio.speedStream,
          builder: (context, snapshot) {
            final speed = snapshot.data ?? _kDefaultSpeed;
            return _MenuTile(
              icon: action.icon,
              label: action.label(l10n),
              trailing: '${speed.toStringAsFixed(1)}x',
              selected: speed != _kDefaultSpeed,
              fontSize: fontSize,
              onTap: onTap,
            );
          },
        );
      case PlayerMenuAction.seekStep:
        final seconds = ref.watch(
          settingsControllerProvider.select((s) => s.seekStepSeconds),
        );
        return _MenuTile(
          icon: action.icon,
          label: action.label(l10n),
          trailing: '${seconds}s',
          selected: seconds != SettingsState.kDefaultSeekStepSeconds,
          fontSize: fontSize,
          onTap: onTap,
        );
      default:
        return _MenuTile(
          icon: action.icon,
          label: action.label(l10n),
          fontSize: fontSize,
          onTap: onTap,
        );
    }
  }
}

/// 可捲動的選單內容;內容超出 sheet 高度時,右側常駐顯示捲動軸,提示還有更多項目。
class _ScrollableMenu extends StatefulWidget {
  const _ScrollableMenu({required this.child});

  final Widget child;

  @override
  State<_ScrollableMenu> createState() => _ScrollableMenuState();
}

class _ScrollableMenuState extends State<_ScrollableMenu> {
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 內容未超出時捲動軸不會繪製,只在可捲動時出現;可直接拖曳。
    return Scrollbar(
      controller: _controller,
      thumbVisibility: true,
      interactive: true,
      child: SingleChildScrollView(
        controller: _controller,
        child: widget.child,
      ),
    );
  }
}

/// 選單列:圖示 + 文字,選取時上色,可選右側狀態文字(如速度倍率)。
class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
    this.trailing,
    this.fontSize,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;
  final String? trailing;

  /// 整份選單共用的文字字級;null 時用預設字級。
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final color = selected ? scheme.primary : null;
    final trailing = this.trailing;
    return SheetActionTile(
      icon: icon,
      label: label,
      labelFontSize: fontSize,
      color: color,
      trailing: trailing == null
          ? null
          : Text(
              trailing,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: color ?? scheme.outline,
              ),
            ),
      onTap: onTap,
    );
  }
}
