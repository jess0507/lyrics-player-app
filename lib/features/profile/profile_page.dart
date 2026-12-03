import 'package:flutter/material.dart';

import 'package:seek_player/features/profile/widgets/profile_card.dart';
import 'package:seek_player/features/profile/widgets/profile_entry.dart';
import 'package:seek_player/features/profile/widgets/profile_entry_tile.dart';
import 'package:seek_player/features/profile/widgets/sign_out_card.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/app_logo_leading.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        // 分頁根頁沒有返回鍵,左側改放 app 圖示。
        leading: const AppLogoLeading(),
        title: Text(l10n.tab_profile),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          for (final group in ProfileEntry.groups) ...[
            ProfileCard(
              children: [
                for (final entry in group) ProfileEntryTile(entry: entry),
              ],
            ),
            const SizedBox(height: 16),
          ],
          const SignOutCard(),
        ],
      ),
    );
  }
}
