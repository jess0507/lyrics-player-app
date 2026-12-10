import 'package:flutter/material.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

/// 搜尋分頁尚未輸入關鍵字時顯示的搜尋紀錄:標題列右側是清除鍵,
/// 下方把搜過的關鍵字排成可換行的膠囊,點一下就重新搜尋該關鍵字。
class SearchHistorySection extends StatelessWidget {
  const SearchHistorySection({
    super.key,
    required this.keywords,
    required this.onSelected,
    required this.onClear,
  });

  final List<String> keywords;
  final ValueChanged<String> onSelected;

  /// 使用者在確認對話框按下刪除後呼叫。
  final VoidCallback onClear;

  /// 單一膠囊的最大寬度,過長的關鍵字以省略號截斷。
  static const _chipMaxWidth = 200.0;

  Future<void> _confirmClear(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.search_history_clear),
        content: Text(l10n.search_history_clear_confirm),
        actions: [
          DialogActionButton(
            label: l10n.common_cancel,
            onPressed: () => Navigator.of(context).pop(false),
            tone: DialogActionTone.neutral,
          ),
          DialogActionButton(
            label: l10n.common_delete,
            onPressed: () => Navigator.of(context).pop(true),
            tone: DialogActionTone.destructive,
          ),
        ],
      ),
    );
    if (confirmed == true) onClear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          // 右側只留 4:清除鍵本身已有留白。
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 4, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.search_history,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.outline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.search_history_clear,
                icon: SvgIcon(Assets.icon.trash, color: scheme.outline),
                onPressed: () => _confirmClear(context),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final keyword in keywords)
                Material(
                  color: scheme.surfaceContainerHighest,
                  shape: const StadiumBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => onSelected(keyword),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: _chipMaxWidth,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Text(
                          keyword,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
