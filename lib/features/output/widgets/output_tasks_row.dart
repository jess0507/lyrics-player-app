import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/features/output/providers/output_task_items_provider.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/action_row.dart';

/// 工具頁的「任務」列:接在工具列之後,點選進入進行中 /
/// 完成的任務曲目清單(`/tools/output/tasks`)。
class OutputTasksRow extends ConsumerWidget {
  const OutputTasksRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final count = ref.watch(outputTaskItemsProvider).length;
    return ActionRow(
      icon: const Icon(Icons.pending_actions_rounded),
      label: l10n.output_tasks,
      // 有曲目時顯示曲數,沒有時說明目前沒有任務。
      description: count > 0
          ? l10n.playlist_track_count(count)
          : l10n.output_tasks_empty,
      onTap: () => context.push('/tools/output/tasks'),
    );
  }
}
