import 'package:flutter/material.dart';

import 'package:seek_player/features/profile/account/widgets/sign_in_button.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/keyboard.dart';

/// Email/密碼表單:登入(帳號不存在時直接註冊)與靠右的忘記密碼連結。
/// 輸入框外觀由上層的 `inputDecorationTheme` 決定。
class SignInEmailForm extends StatelessWidget {
  const SignInEmailForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.busy,
    required this.onSignIn,
    required this.onResetPassword,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool busy;
  final VoidCallback onSignIn;
  final VoidCallback onResetPassword;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final linkStyle = TextButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      minimumSize: const Size(0, 36),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      textStyle: theme.textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w500,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          autocorrect: false,
          onTapOutside: dismissKeyboardOnTapOutside,
          decoration: InputDecoration(hintText: l10n.account_email),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: passwordController,
          obscureText: true,
          onTapOutside: dismissKeyboardOnTapOutside,
          decoration: InputDecoration(hintText: l10n.account_password),
        ),
        const SizedBox(height: 16),
        SignInButton(
          filled: true,
          label: l10n.account_sign_in,
          onPressed: busy ? null : onSignIn,
        ),
        const SizedBox(height: 4),
        // 忘記密碼:靠右的文字連結。
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: busy ? null : onResetPassword,
            style: linkStyle,
            child: Text(l10n.account_forgot_password),
          ),
        ),
      ],
    );
  }
}
