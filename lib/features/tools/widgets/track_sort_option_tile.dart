import 'package:flutter/material.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 排序表單的一列選項。選中時文字用主題色,列尾以上下箭頭標示目前方向
/// (亮的那支為目前方向);[TrackSortField.custom] 不分方向、不顯示箭頭。
class TrackSortOptionTile extends StatelessWidget {
  const TrackSortOptionTile({
    super.key,
    required this.field,
    required this.selected,
    required this.descending,
    required this.onTap,
  });

  final TrackSortField field;
  final bool selected;

  /// 目前的排序方向;只在 [selected] 時有意義。
  final bool descending;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final showDirection = selected && field != TrackSortField.custom;
    return Semantics(
      selected: selected,
      button: true,
      value: showDirection
          ? field.orderLabel(l10n, descending: descending)
          : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  field.label(l10n),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: selected ? scheme.primary : scheme.outline,
                  ),
                ),
              ),
              if (showDirection) _DirectionArrows(descending: descending),
            ],
          ),
        ),
      ),
    );
  }
}

/// 並排的下 / 上箭頭:目前方向那支用主題色,另一支調淡。
class _DirectionArrows extends StatelessWidget {
  const _DirectionArrows({required this.descending});

  final bool descending;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final active = scheme.primary;
    final inactive = scheme.outline.withValues(alpha: 0.4);
    return ExcludeSemantics(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.arrow_downward_rounded,
            size: 18,
            color: descending ? active : inactive,
          ),
          // 兩支箭頭靠攏成一個圖示。
          Transform.translate(
            offset: const Offset(-6, 0),
            child: Icon(
              Icons.arrow_upward_rounded,
              size: 18,
              color: descending ? inactive : active,
            ),
          ),
        ],
      ),
    );
  }
}
