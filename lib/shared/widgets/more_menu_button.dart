import 'package:flutter/material.dart';

import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/sheet_header.dart';

/// [MoreMenuButton] 的一個選項。
class MoreMenuEntry {
  const MoreMenuEntry({
    this.icon,
    this.svgIcon,
    required this.label,
    required this.onSelected,
    this.enabled = true,
    this.destructive = false,
  }) : assert(
         icon != null || svgIcon != null,
         'MoreMenuEntry 需要 icon 或 svgIcon 其中之一',
       );

  /// Material 圖示;有給 [svgIcon] 時不使用。
  final IconData? icon;

  /// SVG 資源圖示(例如垃圾桶);有給時優先於 [icon]。
  final SvgGenImage? svgIcon;
  final String label;
  final VoidCallback onSelected;

  /// false 時選項顯示為停用、不可點(例如掃描中的重新掃描)。
  final bool enabled;

  /// 破壞性操作(例如刪除):圖示與文字改用 error 色。
  final bool destructive;
}

/// 頂欄右側的更多按鈕,點擊後從底部升起表單列出 [entries](例如新增 /
/// 編輯 / 刪除)。沒有任何選項時不顯示。
class MoreMenuButton extends StatelessWidget {
  const MoreMenuButton({super.key, required this.entries, this.title});

  final List<MoreMenuEntry> entries;

  /// 表單最上方的標題(例如播放清單名稱);null 時不顯示標題列。
  final String? title;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) return const SizedBox.shrink();
    return IconButton(
      icon: const Icon(Icons.more_vert_rounded),
      tooltip: MaterialLocalizations.of(context).showMenuTooltip,
      onPressed: () => _showSheet(context),
    );
  }

  /// 點選後先收起表單,再呼叫選項的 callback(由呼叫端開對話框 / 頁面)。
  Future<void> _showSheet(BuildContext context) {
    final title = this.title;
    return showModalBottomSheet<void>(
      context: context,
      // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
      useRootNavigator: true,
      showDragHandle: true,
      // 選項多、螢幕矮(橫向)時表單內容可捲動。
      isScrollControlled: true,
      builder: (sheetContext) {
        final scheme = Theme.of(sheetContext).colorScheme;
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null) SheetHeader(title: title),
                for (final entry in entries)
                  SheetActionTile(
                    icon: entry.icon,
                    svgIcon: entry.svgIcon,
                    label: entry.label,
                    color: entry.destructive ? scheme.error : null,
                    onTap: entry.enabled
                        ? () {
                            Navigator.of(sheetContext).pop();
                            entry.onSelected();
                          }
                        : null,
                  ),
                // 底部留白比照排序表單。
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}
