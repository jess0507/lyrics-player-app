import 'package:flutter/material.dart';

import 'package:seek_player/l10n/app_localizations.dart';

/// 登入方式選項與輸入表單之間的分隔:兩條細線中間夾「或」。
class SignInOrDivider extends StatelessWidget {
  const SignInOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final line = Expanded(
      child: Divider(height: 1, thickness: 1, color: scheme.outlineVariant),
    );
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            AppLocalizations.of(context)!.account_or,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: scheme.outline,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        line,
      ],
    );
  }
}
