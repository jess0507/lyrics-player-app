import 'package:flutter/material.dart';

import 'package:seek_player/features/profile/widgets/profile_card.dart';
import 'package:seek_player/features/profile/widgets/profile_entry.dart';
import 'package:seek_player/features/profile/widgets/profile_entry_tile.dart';
import 'package:seek_player/features/profile/widgets/sign_out_card.dart';
import 'package:seek_player/shared/widgets/app_logo_leading.dart';
import 'package:seek_player/shared/widgets/app_name_title.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // 分頁根頁沒有返回鍵,左側改放 app 圖示。
        leading: const AppLogoLeading(),
        title: const AppNameTitle(),
      ),
      body: ListView(
        // 內容會延伸到半透明的底部導覽列後方,底部補上其高度,最後一列才不會被蓋住。
        padding: EdgeInsets.only(
          top: 16,
          bottom: 16 + MediaQuery.paddingOf(context).bottom,
        ),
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
