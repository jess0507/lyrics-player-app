import 'package:flutter/material.dart';

/// 單行文字,把其中符合 [query] 的片段(不分大小寫,全部出現處)標成主題色。
/// 搜尋結果用來標示命中的位置;[query] 為空時就是一般的 Text。
class HighlightedText extends StatelessWidget {
  const HighlightedText(
    this.text, {
    super.key,
    required this.query,
    this.style,
  });

  final String text;

  /// 要標示的關鍵字;null 或空字串不標示。
  final String? query;

  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final needle = query?.trim().toLowerCase() ?? '';
    final haystack = text.toLowerCase();
    // 少數字元轉小寫後長度會變,索引對不上原字串,這時不標示。
    if (needle.isEmpty || haystack.length != text.length) {
      return Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style,
      );
    }
    final highlight = TextStyle(color: Theme.of(context).colorScheme.primary);
    final spans = <TextSpan>[];
    var start = 0;
    while (true) {
      final index = haystack.indexOf(needle, start);
      if (index < 0) break;
      if (index > start) {
        spans.add(TextSpan(text: text.substring(start, index)));
      }
      start = index + needle.length;
      spans.add(TextSpan(text: text.substring(index, start), style: highlight));
    }
    if (start < text.length) spans.add(TextSpan(text: text.substring(start)));
    return Text.rich(
      TextSpan(children: spans),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: style,
    );
  }
}
