import 'package:flutter/material.dart';

import 'package:seek_player/features/profile/account/widgets/country_code_dropdown.dart';
import 'package:seek_player/features/profile/account/widgets/sign_in_button.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/keyboard.dart';

/// 手機 OTP 表單:先輸入號碼寄送驗證碼,寄出後([codeSent])改為輸入
/// 驗證碼完成登入。輸入框外觀由上層的 `inputDecorationTheme` 決定。
class SignInPhoneForm extends StatelessWidget {
  const SignInPhoneForm({
    super.key,
    required this.phoneController,
    required this.smsCodeController,
    required this.dialCode,
    required this.onDialCodeChanged,
    required this.codeSent,
    required this.busy,
    required this.onSendCode,
    required this.onVerifyCode,
  });

  final TextEditingController phoneController;
  final TextEditingController smsCodeController;
  final DialCode dialCode;
  final ValueChanged<DialCode> onDialCodeChanged;

  /// 驗證碼是否已寄出。
  final bool codeSent;
  final bool busy;
  final VoidCallback onSendCode;
  final VoidCallback onVerifyCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 132,
              child: CountryCodeDropdown(
                value: dialCode,
                enabled: !codeSent,
                onChanged: onDialCodeChanged,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: phoneController,
                enabled: !codeSent,
                keyboardType: TextInputType.phone,
                onTapOutside: dismissKeyboardOnTapOutside,
                decoration: InputDecoration(hintText: l10n.account_phone),
              ),
            ),
          ],
        ),
        if (codeSent) ...[
          const SizedBox(height: 12),
          TextField(
            controller: smsCodeController,
            keyboardType: TextInputType.number,
            onTapOutside: dismissKeyboardOnTapOutside,
            decoration: InputDecoration(hintText: l10n.account_sms_code),
          ),
        ],
        const SizedBox(height: 16),
        SignInButton(
          filled: true,
          label: codeSent ? l10n.account_verify_code : l10n.account_send_code,
          onPressed: busy ? null : (codeSent ? onVerifyCode : onSendCode),
        ),
      ],
    );
  }
}
