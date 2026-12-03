import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/features/profile/feedback/send_feedback_action.dart';
import 'package:seek_player/features/profile/reset/reset_app_action.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 「更多」頁的每一列:icon、標籤與點擊行為都集中在這裡,
/// 頁面本身只負責依 [groups] 分卡片畫出來。
enum ProfileEntry {
  account(Icons.account_circle_outlined, path: 'account'),
  settings(Icons.settings_outlined, path: 'settings'),
  statistics(Icons.insights_outlined, path: 'statistics'),
  feedback(Icons.mail_outline),
  reset(Icons.restart_alt),
  about(Icons.info_outline, path: 'about');

  const ProfileEntry(this.icon, {this.path});

  /// 頁面上的卡片分組:每個內層 list 是一張卡片,由上而下排列。
  static const groups = <List<ProfileEntry>>[
    [account, statistics],
    [settings, feedback, about],
    [reset],
  ];

  final IconData icon;

  /// 導頁目標(`/profile/<path>`);null 代表點擊執行動作而非導頁。
  final String? path;

  bool get navigates => path != null;

  String label(AppLocalizations l10n) => switch (this) {
    account => l10n.profile_account,
    statistics => l10n.profile_statistics,
    settings => l10n.profile_settings,
    about => l10n.profile_about,
    reset => l10n.profile_reset,
    feedback => l10n.profile_feedback,
  };

  Future<void> onTap(BuildContext context, WidgetRef ref) async {
    switch (this) {
      // 備份區塊放在帳戶頁最上方(登入後顯示),不再獨立成入口。
      case account || statistics || settings || about:
        context.go('/profile/$path');
      case reset:
        await confirmAndResetApp(context, ref);
      case feedback:
        await sendFeedback(context);
    }
  }
}
