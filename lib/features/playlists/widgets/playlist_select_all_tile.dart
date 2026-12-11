import 'package:flutter/material.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 「新增歌曲」頁曲目清單上方的「全選」列:左側圓形勾選鈕([allSelected]
/// 時為實心)+ 主題色標籤,對象為目前篩選 / 搜尋出的曲目。
/// 勾選鈕與下方曲目列([PlaylistAddTracksList])的勾選鈕對齊。
class PlaylistSelectAllTile extends StatelessWidget {
  const PlaylistSelectAllTile({
    super.key,
    required this.allSelected,
    required this.onTap,
  });

  /// 目前列出的曲目是否全部已選取。
  final bool allSelected;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Semantics(
      checked: allSelected,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Icon(
                allSelected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                size: 28,
                // 未全選時用偏淡的灰,全選後才上主題色。
                color: allSelected ? scheme.primary : scheme.outlineVariant,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  l10n.playlist_select_all,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  // 字級 / 字重與曲目列的標題一致,顏色用主題色。
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
