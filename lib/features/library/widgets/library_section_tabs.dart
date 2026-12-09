import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/widgets/library_section_tab_pill.dart';
import 'package:seek_player/features/library/widgets/library_section_tabs_trailing.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';

/// 「媒體庫」頂欄下方的區塊切換列:每個 [LibrarySection] 一個膠囊形 tag,
/// 未選中是淡底色、選中是鮮豔的主題種子色實心底,左右滑動頁面時主題色底跟著滑到相鄰的 tag。
///
/// 帶 [trailing] 時,它固定在列的最右側(結尾側),tag 可以捲到它的背後。
class LibrarySectionTabs extends ConsumerWidget {
  const LibrarySectionTabs({
    super.key,
    required this.controller,
    this.trailing,
  });

  /// 與 LibraryPage 的 TabBarView 共用,底色位置跟著滑動進度走。
  final TabController controller;

  /// 固定在最右側的動作按鈕(見 [LibrarySectionTabsTrailing]);null 則不顯示。
  final LibrarySectionTabsTrailing? trailing;

  static const _height = 34.0;

  /// 相鄰兩個 tag 膠囊之間的間距。
  static const _gap = 8.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final radius = BorderRadius.circular(_height / 2);
    // 選中底色直接用種子色:scheme.primary 是 fromSeed 推導的色調,深色模式下
    // 偏粉、不夠鮮豔。單色主題的種子色只是灰,仍用 scheme 的強調色。
    final seed = ref.watch(
      settingsControllerProvider.select((s) => s.seedColor),
    );
    final selectedColor = seed.isMono ? scheme.primary : seed.color;
    // 種子色大多夠深,配白字;只有黃這類很亮的顏色才改深色字。
    final onSelectedColor = seed.isMono
        ? scheme.onPrimary
        : selectedColor.computeLuminance() > 0.5
        ? Colors.black87
        : Colors.white;
    final animation = controller.animation!;
    final labelStyle = theme.textTheme.labelLarge?.copyWith(
      fontWeight: FontWeight.w500,
    );
    // 外層 Column 預設置中,可捲動的 TabBar 會縮成內容寬而跑到中間;
    // 撐滿整列寬,tag 才會靠起始側(左)排列。
    final tabs = Container(
      width: double.infinity,
      // 頂欄收起後 tag 列直接貼在狀態列下方,上下各留 8 才不會擠。
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TabBar(
        controller: controller,
        // 區塊多、語系字長時可能超出螢幕寬,改為可水平捲動並靠起始側排列。
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        // 每個 tag 左右各留半個間距(labelPadding),整列再補到距邊 16。
        // 有結尾側按鈕時多留它的寬度,最後一個 tag 才能捲出按鈕背後。
        padding: EdgeInsetsDirectional.only(
          start: 16 - _gap / 2,
          end: trailing == null
              ? 16 - _gap / 2
              : LibrarySectionTabsTrailing.width,
        ),
        labelPadding: const EdgeInsets.symmetric(horizontal: _gap / 2),
        // 不要預設的底線與分隔線,改以整個 tag 大小的膠囊底色標示選中;
        // indicator 內縮掉 tag 間距,大小才會與未選中的膠囊一致。
        dividerHeight: 0,
        indicatorWeight: 0,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.symmetric(horizontal: _gap / 2),
        indicator: BoxDecoration(color: selectedColor, borderRadius: radius),
        splashBorderRadius: radius,
        labelColor: onSelectedColor,
        unselectedLabelColor: scheme.onSurfaceVariant,
        labelStyle: labelStyle,
        unselectedLabelStyle: labelStyle,
        tabs: [
          for (final section in LibrarySection.values)
            Tab(
              height: _height,
              child: LibrarySectionTabPill(
                animation: animation,
                index: section.index,
                label: section.label(l10n),
              ),
            ),
        ],
      ),
    );
    final trailingButton = trailing;
    if (trailingButton == null) return tabs;
    return Stack(
      children: [
        tabs,
        PositionedDirectional(top: 0, bottom: 0, end: 0, child: trailingButton),
      ],
    );
  }
}
