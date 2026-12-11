import 'package:flutter/material.dart';

/// 「新增歌曲」/「編輯播放清單」頁底部的確認鈕:整寬的膠囊形主題色按鈕,
/// 按下才把頁面內的選取 / 編輯結果一次寫回播放清單。
/// [onPressed] 為 null(沒有選取或沒有變更)時停用。
class PlaylistConfirmButton extends StatelessWidget {
  const PlaylistConfirmButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            shape: const StadiumBorder(),
            textStyle: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ),
    );
  }
}
