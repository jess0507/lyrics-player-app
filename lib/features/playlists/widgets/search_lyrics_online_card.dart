import 'package:flutter/material.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 搜尋分頁輸入關鍵字後固定顯示在結果最上面的列:「搜尋『關鍵字』的歌詞」,
/// 關鍵字標成主題色;點一下改到線上找歌詞。
class SearchLyricsOnlineCard extends StatelessWidget {
  const SearchLyricsOnlineCard({
    super.key,
    required this.keyword,
    required this.onTap,
  });

  final String keyword;
  final VoidCallback onTap;

  /// 不會出現在翻譯字串裡的佔位字元。
  static const _placeholder = '\u0000';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // 先用佔位字元套進句子再拆開,取得關鍵字前後的文字;
    // 直接在整句裡找關鍵字的話,很短的關鍵字會連句子本身的字一起標色。
    final sentence = l10n.search_lyrics_for(_placeholder).split(_placeholder);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                SvgIcon(Assets.icon.search, size: 20, color: scheme.outline),
                const SizedBox(width: 12),
                Expanded(
                  // 整句用淡灰,只有關鍵字標成主題色。
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: sentence.first),
                        TextSpan(
                          text: keyword,
                          style: TextStyle(color: scheme.primary),
                        ),
                        TextSpan(text: sentence.last),
                      ],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: scheme.outline,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // 往左上的箭頭:代表「拿這個關鍵字去搜尋」。
                Icon(Icons.north_west_rounded, size: 20, color: scheme.outline),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
