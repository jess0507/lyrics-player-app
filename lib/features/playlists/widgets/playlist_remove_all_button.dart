import 'package:flutter/material.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

/// 「編輯播放清單」頁排序右側的全部移除鈕:確認後呼叫 [onRemoveAll],
/// 由頁面把目前篩選 / 搜尋出的曲目從編輯中的清單移除(儲存後才生效)。
/// [onRemoveAll] 為 null(沒有可移除的曲目)時停用。
class PlaylistRemoveAllButton extends StatelessWidget {
  const PlaylistRemoveAllButton({super.key, required this.onRemoveAll});

  final VoidCallback? onRemoveAll;

  Future<void> _confirmRemoveAll(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.playlist_remove_all),
        content: Text(l10n.playlist_remove_all_confirm),
        actions: [
          DialogActionButton(
            label: l10n.common_cancel,
            onPressed: () => Navigator.of(context).pop(false),
            tone: DialogActionTone.neutral,
          ),
          DialogActionButton(
            label: l10n.common_confirm,
            onPressed: () => Navigator.of(context).pop(true),
            tone: DialogActionTone.destructive,
          ),
        ],
      ),
    );
    if (confirmed == true) onRemoveAll?.call();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return IconButton(
      tooltip: l10n.playlist_remove_all,
      icon: const Icon(Icons.delete_sweep_rounded),
      onPressed: onRemoveAll == null ? null : () => _confirmRemoveAll(context),
    );
  }
}
