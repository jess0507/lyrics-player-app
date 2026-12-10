import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restart_app/restart_app.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/profile/reset/app_data_reset_service.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

/// 重置前先跳確認 dialog;確認後清空 app 資料。由系統清除並直接終止
/// process(見 AppDataResetService),失敗退回手動清除再重啟。
Future<void> confirmAndResetApp(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context)!;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.profile_reset_title),
      content: Text(l10n.profile_reset_message),
      actions: [
        DialogActionButton(
          label: l10n.common_cancel,
          onPressed: () => Navigator.pop(context, false),
          tone: DialogActionTone.neutral,
        ),
        DialogActionButton(
          label: l10n.common_confirm,
          onPressed: () => Navigator.pop(context, true),
          tone: DialogActionTone.destructive,
        ),
      ],
    ),
  );
  // 確認後 process 會立即結束,事件可能來不及上傳(GA SDK 無 flush API)。
  logAnalyticsAction(
    ProfileAction.resetApp,
    result: confirmed == true
        ? AnalyticsResult.confirmed
        : AnalyticsResult.cancelled,
  );
  if (confirmed != true) return;
  final clearedBySystem = await ref.read(appDataResetServiceProvider).reset();
  if (clearedBySystem) return;
  await Restart.restartApp(mode: RestartMode.process);
}
