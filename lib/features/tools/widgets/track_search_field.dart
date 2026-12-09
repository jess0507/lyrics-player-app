import 'package:flutter/material.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 選曲 / 清單頁頂欄的搜尋欄位:比頁面底色深一階的膠囊,左側搜尋 icon、
/// 其後接提示文字,開啟即聚焦;輸入後右側出現清除鍵。
/// 關閉搜尋由頂欄左側的返回鍵處理,欄位本身不帶關閉按鈕。
class TrackSearchField extends StatelessWidget {
  const TrackSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    this.autofocus = true,
    this.hintText,
    this.onSubmitted,
    this.focusNode,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  /// 開啟即聚焦並彈出鍵盤;常駐的搜尋分頁不需要,設為 false。
  final bool autofocus;

  /// 欄位內的提示文字;null 用通用的「搜尋」。
  final String? hintText;

  /// 按下鍵盤的搜尋鍵時呼叫。
  final ValueChanged<String>? onSubmitted;

  /// 需要由外部控制聚焦時傳入(例如搜尋分頁每次切回來都重新聚焦)。
  final FocusNode? focusNode;

  static const _iconSize = 20.0;

  void _clear() {
    controller.clear();
    // controller.clear() 不會觸發 TextField 的 onChanged,手動通知。
    onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final textStyle = theme.textTheme.bodyLarge;
    return TextField(
      controller: controller,
      focusNode: focusNode,
      autofocus: autofocus,
      textInputAction: TextInputAction.search,
      style: textStyle,
      decoration: InputDecoration(
        hintText: hintText ?? l10n.music_search,
        // 淡色文字用 w500,避免看起來單薄。
        hintStyle: textStyle?.copyWith(
          color: scheme.outline,
          fontWeight: FontWeight.w500,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
          child: SvgIcon(
            Assets.icon.search,
            size: _iconSize,
            color: scheme.outline,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          // 沒有輸入時不顯示清除鍵,只留右側留白。
          builder: (context, value, _) => value.text.isEmpty
              ? const SizedBox(width: 18)
              : Padding(
                  padding: const EdgeInsetsDirectional.only(end: 4),
                  child: IconButton(
                    visualDensity: VisualDensity.compact,
                    iconSize: _iconSize,
                    color: scheme.outline,
                    icon: const Icon(Icons.close_rounded),
                    onPressed: _clear,
                  ),
                ),
        ),
        suffixIconConstraints: const BoxConstraints(),
        filled: true,
        // 頁面底色是淺灰 / 近黑,欄位再深(亮)一階才看得出範圍。
        fillColor: scheme.surfaceContainerHighest,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: onChanged,
      onSubmitted: onSubmitted,
    );
  }
}
