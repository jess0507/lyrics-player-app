import 'package:flutter/material.dart';
import 'package:seek_player/features/library/models/collection_sort.dart';
import 'package:seek_player/features/tools/widgets/track_sort_option_tile.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 開啟播放清單 / 資料夾的排序表單;點選項即套用並關閉、回傳新設定,
/// 直接關閉回 null。[fields] 為可選的排序欄位。
Future<CollectionSort?> showCollectionSortSheet(
  BuildContext context, {
  required String title,
  required CollectionSort current,
  required List<CollectionSortField> fields,
}) {
  return showModalBottomSheet<CollectionSort>(
    context: context,
    // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
    useRootNavigator: true,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) =>
        CollectionSortSheet(title: title, current: current, fields: fields),
  );
}

/// 排序表單:一列一個欄位,點了就套用。點其他欄位換成該欄位的預設方向;
/// 再點一次目前的欄位則反轉方向(列尾的箭頭標示目前方向)。
class CollectionSortSheet extends StatelessWidget {
  const CollectionSortSheet({
    super.key,
    required this.title,
    required this.current,
    required this.fields,
  });

  final String title;
  final CollectionSort current;
  final List<CollectionSortField> fields;

  CollectionSort _next(CollectionSortField field) => CollectionSort(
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
                title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            for (final field in fields)
              TrackSortOptionTile(
                label: field.label(l10n),
                selected: field == current.field,
                descending: current.descending,
                orderLabel: field.orderLabel(
                  l10n,
                  descending: current.descending,
                ),
                onTap: () => Navigator.of(context).pop(_next(field)),
              ),
          ],
        ),
      ),
    );
  }
}
