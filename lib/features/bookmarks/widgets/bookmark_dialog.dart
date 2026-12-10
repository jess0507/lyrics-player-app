import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/bookmarks/services/bookmark_repository.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/format.dart';
import 'package:seek_player/shared/keyboard.dart';
import 'package:seek_player/shared/widgets/app_toast.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

/// 註記(書籤名稱)的字數上限。
const _kNoteMaxLength = 50;

/// 加入書籤的對話框:顯示要加入的時間點 [position]、可選填的註記(書籤名稱),
/// 以及取消 / 加入按鈕。[position] 由呼叫端在點選選單項目當下取得,
/// 對話框開著時歌還在走,不以按「加入」的時間為準。
Future<void> showBookmarkDialog(
  BuildContext context, {
  required String trackId,
  required String title,
  required Duration position,
}) => showDialog<void>(
  context: context,
  builder: (_) =>
      _BookmarkDialog(trackId: trackId, title: title, position: position),
);

class _BookmarkDialog extends ConsumerStatefulWidget {
  const _BookmarkDialog({
    required this.trackId,
    required this.title,
    required this.position,
  });

  final String trackId;
  final String title;
  final Duration position;

  @override
  ConsumerState<_BookmarkDialog> createState() => _BookmarkDialogState();
}

class _BookmarkDialogState extends ConsumerState<_BookmarkDialog> {
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _add() {
    final note = _noteController.text.trim();
    logAnalyticsAction(PlayerAction.bookmarkAdd);
    ref
        .read(bookmarkRepositoryProvider)
        .add(
          trackId: widget.trackId,
          title: widget.title,
          position: widget.position,
          note: note.isEmpty ? null : note,
        );
    showAppToast(
      AppLocalizations.of(
        context,
      )!.bookmark_added(formatDuration(widget.position)),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AlertDialog(
      title: Text(l10n.bookmark_add),
      // 鍵盤彈出時內容可捲動,不會 overflow。
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.bookmark_outline, color: theme.colorScheme.primary),
              const SizedBox(width: 12),
              Text(
                formatDuration(widget.position),
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _noteController,
            maxLength: _kNoteMaxLength,
            textCapitalization: TextCapitalization.sentences,
            onTapOutside: dismissKeyboardOnTapOutside,
            decoration: InputDecoration(hintText: l10n.bookmark_note),
            onSubmitted: (_) => _add(),
          ),
        ],
      ),
      actions: [
        DialogActionButton(
          label: l10n.common_cancel,
          onPressed: () => Navigator.of(context).pop(),
        ),
        DialogActionButton(label: l10n.bookmark_add, onPressed: _add),
      ],
    );
  }
}
