import 'package:flutter/material.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/widgets/track_sort_option_tile.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 開啟排序表單;點選項即套用並關閉、回傳新設定,直接關閉回 null。
/// [fields] 為可選的排序欄位,預設 [TrackSortField.defaults]。
Future<TrackSort?> showTrackSortSheet(
  BuildContext context, {
  required TrackSort current,
  List<TrackSortField>? fields,
}) {
  return showModalBottomSheet<TrackSort>(
    context: context,
    // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
    useRootNavigator: true,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => TrackSortSheet(
      current: current,
      fields: fields ?? TrackSortField.defaults,
    ),
  );
}

/// 排序表單:一列一個欄位,點了就套用。點其他欄位換成該欄位的預設方向;
/// 再點一次目前的欄位則反轉方向(列尾的箭頭標示目前方向)。
class TrackSortSheet extends StatelessWidget {
  const TrackSortSheet({
    super.key,
    required this.current,
    required this.fields,
  });

  final TrackSort current;
  final List<TrackSortField> fields;

  TrackSort _next(TrackSortField field) => TrackSort(
    field: field,
    descending: field == current.field
        ? !current.descending
        : field.defaultDescending,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              child: Text(
                l10n.tools_sort_by,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            for (final field in fields) ...[
              // 清單順序不分方向、性質不同,用分隔線和其他欄位隔開。
              if (field == TrackSortField.custom)
                Divider(
                  indent: 12,
                  endIndent: 12,
                  color: theme.colorScheme.outlineVariant.withValues(
                    alpha: 0.5,
                  ),
                ),
              TrackSortOptionTile(
                label: field.label(l10n),
                selected: field == current.field,
                descending: current.descending,
                // 清單順序不分方向。
                orderLabel: field == TrackSortField.custom
                    ? null
                    : field.orderLabel(l10n, descending: current.descending),
                onTap: () => Navigator.of(context).pop(
                  // 清單順序沒有方向可切,再點一次維持原樣。
                  field == TrackSortField.custom
                      ? const TrackSort(field: TrackSortField.custom)
                      : _next(field),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
