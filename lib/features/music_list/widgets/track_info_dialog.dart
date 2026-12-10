import 'package:flutter/material.dart';

import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/format.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

/// 顯示曲目詳細資訊的彈出對話框(標題、演出者、時長、檔案位置)。
Future<void> showTrackInfoDialog(BuildContext context, Track track) {
  final l10n = AppLocalizations.of(context)!;
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(track.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoRow(
            label: l10n.track_info_artist,
            value: track.artist ?? l10n.common_unknown,
          ),
          _InfoRow(
            label: l10n.track_info_duration,
            value: track.duration == null
                ? l10n.common_unknown
                : formatDuration(track.duration!),
          ),
          // 有實體路徑就顯示路徑,還原不到(外部開啟的 content URI)才退回 URI。
          _InfoRow(
            label: l10n.track_info_location,
            value: track.filePath.isNotEmpty ? track.filePath : track.uri,
          ),
        ],
      ),
      actions: [
        DialogActionButton(
          label: l10n.common_ok,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    ),
  );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 欄位名稱:偏淡的灰,字重 w500 補回變淡後的單薄感。
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.outline,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          // 值:比欄位名稱大一階、用主要文字色,一眼先看到內容。
          SelectableText(
            value,
            style: theme.textTheme.bodyLarge?.copyWith(color: scheme.onSurface),
          ),
        ],
      ),
    );
  }
}
