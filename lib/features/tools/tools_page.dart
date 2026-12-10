import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/output/widgets/output_tasks_row.dart';
import 'package:seek_player/features/tools/models/tool_kind.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/action_row.dart';
import 'package:seek_player/shared/widgets/action_row_group.dart';
import 'package:seek_player/shared/widgets/app_logo_leading.dart';
import 'package:seek_player/shared/widgets/app_name_title.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 「工具」分頁:集中針對單首曲目加工的功能(製作歌詞、更改封面 …),
/// 不必先播放、進播放頁才找得到。點工具後進選曲頁。
/// 所有工具收在同一張卡片裡,一列一個(名稱 + 說明),最後接「任務」列
/// (見 [OutputTasksRow])。
class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        // 分頁根頁沒有返回鍵,左側改放 app 圖示。
        leading: const AppLogoLeading(),
        title: const AppNameTitle(),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 2),
        children: [
          ActionRowGroup(
            children: [
              for (final tool in ToolKind.values)
                ActionRow(
                  // 工具頁的圖示都用 SVG:「製作歌詞」是 app 的招牌功能,用 app logo;
                  // 其餘用自訂的 SVG。全部畫成單色剪影,同一個主題色。
                  icon: SvgIcon(switch (tool) {
                    ToolKind.lyrics => Assets.icon.appLogoSvg,
                    ToolKind.lyricsEdit => Assets.icon.edit,
                    ToolKind.cover => Assets.icon.image,
                  }),
                  label: tool.label(l10n),
                  description: tool.description(l10n),
                  onTap: () {
                    // 路由樣板 `/tools/:tool` 分不出工具種類,另記選了哪個工具。
                    logAnalyticsAction(ToolsAction.selectTool, option: tool);
                    context.push('/tools/${tool.name}');
                  },
                ),
              // 先用工具才會有任務,接在工具之後。
              const OutputTasksRow(),
            ],
          ),
        ],
      ),
    );
  }
}
