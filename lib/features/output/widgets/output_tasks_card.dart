import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/features/output/providers/output_task_items_provider.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/action_card.dart';

/// 工具頁的「任務」卡片:與工具卡片排在同一個格狀區,點選進入進行中 /
/// 完成的任務曲目清單(`/tools/output/tasks`)。
class OutputTasksCard extends ConsumerWidget {
  const OutputTasksCard({super.key});

  /// 卡片 icon 的主色,與工具卡片的顏色錯開。
  static const _accent = Color(0xFF3B82F6);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final count = ref.watch(outputTaskItemsProvider).length;
    return ActionCard(
      icon: const Icon(Icons.pending_actions_outlined),
      label: l10n.output_tasks,
      accent: _accent,
      // 沒有曲目時不顯示曲數,卡片高度固定不受影響;改由長按提示說明。
      caption: count > 0 ? l10n.playlist_track_count(count) : null,
      tooltip: count > 0 ? null : l10n.output_tasks_empty,
      onTap: () => context.push('/tools/output/tasks'),
    );
  }
}
