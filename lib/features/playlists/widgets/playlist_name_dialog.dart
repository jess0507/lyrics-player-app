import 'package:flutter/material.dart';

import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/keyboard.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

/// 播放清單名稱的長度上限,輸入框右下角的計數也用這個值。
const _maxNameLength = 200;

/// 輸入播放清單名稱的對話框,建立與重新命名共用。
/// 回傳整理後的名稱;取消或留空回 null。
Future<String?> showPlaylistNameDialog(
  BuildContext context, {
  required String title,
  String initialName = '',
}) {
  return showDialog<String>(
    context: context,
    builder: (context) =>
        PlaylistNameDialog(title: title, initialName: initialName),
  );
}

/// 標題、底線輸入框(含字數計數)與「取消 / 確認」兩個文字按鈕。
/// 名稱留空時確認鈕停用。
class PlaylistNameDialog extends StatefulWidget {
  const PlaylistNameDialog({
    super.key,
    required this.title,
    this.initialName = '',
  });

  final String title;
  final String initialName;

  @override
  State<PlaylistNameDialog> createState() => _PlaylistNameDialogState();
}

class _PlaylistNameDialogState extends State<PlaylistNameDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialName,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? get _name {
    final trimmed = _controller.text.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  void _submit() {
    final name = _name;
    if (name == null) return;
    Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: _maxNameLength,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        onTapOutside: dismissKeyboardOnTapOutside,
        // 確認鈕的啟用狀態跟著內容變。
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _submit(),
        style: textTheme.titleMedium,
        decoration: InputDecoration(
          hintText: l10n.playlist_name_hint,
          hintStyle: textTheme.titleMedium?.copyWith(
            color: scheme.outline,
            fontWeight: FontWeight.w500,
          ),
          counterStyle: textTheme.bodySmall?.copyWith(
            color: scheme.outline,
            fontWeight: FontWeight.w500,
          ),
          filled: false,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: scheme.outlineVariant, width: 1.5),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: scheme.primary, width: 2),
          ),
        ),
      ),
      actions: [
        DialogActionButton(
          label: l10n.common_cancel,
          onPressed: () => Navigator.of(context).pop(),
        ),
        DialogActionButton(
          label: l10n.common_confirm,
          onPressed: _name == null ? null : _submit,
        ),
      ],
    );
  }
}
