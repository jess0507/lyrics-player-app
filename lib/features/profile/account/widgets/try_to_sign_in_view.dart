import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';

import 'package:seek_player/core/auth/auth_service.dart';
import 'package:seek_player/core/crash_reporter.dart';
import 'package:seek_player/core/network/ensure_online.dart';
import 'package:seek_player/core/sync/sign_in_sync_plan.dart';
import 'package:seek_player/core/sync/sync_service.dart';
import 'package:seek_player/features/profile/account/providers/sign_in_in_progress_provider.dart';
import 'package:seek_player/features/profile/account/widgets/country_code_dropdown.dart';
import 'package:seek_player/features/profile/account/widgets/sign_in_email_form.dart';
import 'package:seek_player/features/profile/account/widgets/sign_in_or_divider.dart';
import 'package:seek_player/features/profile/account/widgets/sign_in_phone_form.dart';
import 'package:seek_player/features/profile/account/widgets/sign_in_button.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/keyboard.dart';
import 'package:seek_player/shared/theme/app_theme.dart';
import 'package:seek_player/shared/widgets/app_toast.dart';

/// 未登入:選擇 Google、手機簡訊 OTP 或 Email/密碼登入。
/// 選擇手機或 Email 後,才在登入選項下方展開對應的輸入表單。
class TryToSignInView extends ConsumerStatefulWidget {
  const TryToSignInView({super.key});

  @override
  ConsumerState<TryToSignInView> createState() => _TryToSignInViewState();
}

/// 目前展開的登入方式(none 表示尚未選擇,只顯示選項清單)。
enum _Method { none, phone, email }

class _TryToSignInViewState extends ConsumerState<TryToSignInView> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _phone = TextEditingController();
  final _smsCode = TextEditingController();
  bool _busy = false;
  _Method _method = _Method.none;

  /// 目前選擇的國碼(預設為清單首項台灣)。
  DialCode _dialCode = kDialCodes.first;

  /// 手機 OTP 寄出後取得的 verificationId;非 null 時顯示驗證碼輸入。
  String? _verificationId;

  @override
  void initState() {
    super.initState();
    // 進入登入頁就探一次網路:離線時送出離線事件,由 OfflineToastListener
    // 顯示提示,使用者不必等到按下登入才發現連不上。
    unawaited(ensureOnline(ref));
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _phone.dispose();
    _smsCode.dispose();
    super.dispose();
  }

  AuthService get _auth => ref.read(authServiceProvider);

  /// 屬於「帳號或密碼錯誤」的 FirebaseAuthException code。
  /// 新版 SDK 為避免帳號列舉,帳密錯誤一律回報 invalid-credential;
  /// 舊版則分為 wrong-password / user-not-found。
  static const _badCredentialCodes = {
    'invalid-credential',
    'wrong-password',
    'user-not-found',
    'invalid-email',
    'INVALID_LOGIN_CREDENTIALS',
  };

  /// 執行 [action],成功回傳 true、失敗顯示錯誤並回傳 false。
  /// 進入流程前先收起鍵盤,避免鍵盤擋住等待中的畫面與結果提示。
  /// 未指定 [failureMessage] 時視為登入流程:帳密錯誤顯示專屬訊息,
  /// 其他錯誤顯示「登入失敗」。
  Future<bool> _run(
    Future<void> Function() action, {
    String? failureMessage,
  }) async {
    dismissKeyboard();
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await action();
      return true;
    } on FirebaseAuthException catch (e, s) {
      debugPrint(
        '[Account] FirebaseAuthException code=${e.code} '
        'message=${e.message}\n$s',
      );
      final isBadCredential =
          failureMessage == null && _badCredentialCodes.contains(e.code);
      _showMessage(
        isBadCredential
            ? l10n.account_invalid_credentials
            : failureMessage ?? l10n.account_sign_in_failed,
      );
      return false;
    } catch (e, s) {
      reportError(e, s, reason: '登入流程未預期錯誤');
      _showMessage(failureMessage ?? l10n.account_sign_in_failed);
      return false;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    showAppToast(message);
  }

  /// 選擇登入方式(展開對應表單);離開手機方式時重置驗證碼狀態。
  void _select(_Method method) {
    // 再點一次已展開的方式則收合表單。
    final next = method == _method ? _Method.none : method;
    if (next != _Method.none) {
      logAnalyticsAction(AccountAction.signInMethodSelect, option: next);
    }
    setState(() {
      _method = next;
      if (next != _Method.phone) _verificationId = null;
    });
  }

  Future<void> _sendOtp() async {
    final l10n = AppLocalizations.of(context)!;
    final e164 = _composeE164();
    if (e164 == null) return;
    // 部分 Android 裝置自動帶入驗證碼直接完成登入,不經 _verifyOtp,
    // 沒有登入 loading 可等:不詢問,衝突領域等下次自動上傳。
    final sync = ref.read(syncServiceProvider);
    final ok = await _run(() async {
      final id = await _auth.sendPhoneOtp(
        e164,
        onAutoVerified: () => unawaited(sync.syncAfterSignIn()),
      );
      if (mounted) setState(() => _verificationId = id);
    });
    logAnalyticsAction(
      AccountAction.phoneCodeRequest,
      result: ok ? AnalyticsResult.success : AnalyticsResult.failure,
    );
    if (ok) _showMessage(l10n.account_code_sent);
  }

  /// 將國碼與輸入號碼組成 E.164(如 `+886912345678`),無號碼時回傳 null。
  ///
  /// 移除非數字字元,並去掉主幹碼前綴的單一前導 0(多數國家適用)。
  String? _composeE164() {
    var national = _phone.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (national.startsWith('0')) national = national.substring(1);
    if (national.isEmpty) return null;
    return '${_dialCode.code}$national';
  }

  Future<void> _verifyOtp() async {
    final id = _verificationId;
    final code = _smsCode.text.trim();
    if (id == null || code.isEmpty) return;
    await _signIn((auth) => auth.signInWithSmsCode(id, code));
  }

  /// Email/密碼登入;帳號不存在時直接註冊(見 [AuthService.signInWithEmail])。
  /// 新帳號雲端全空,同步判斷會直接把本機資料推上去,不會跳對話框。
  Future<void> _signInEmail() async {
    final email = _email.text.trim();
    final password = _password.text;
    if (email.isEmpty || password.isEmpty) return;
    await _signIn((auth) => auth.signInWithEmail(email, password));
  }

  /// Google 登入。使用者於選帳號畫面取消時不算成功也不算失敗
  /// (見 [_signIn] 以 currentUser 區分)。
  Future<void> _signInGoogle() => _signIn((auth) => auth.signInWithGoogle());

  /// 登入,並在同一個 loading 內完成登入後的同步判斷
  /// ([SyncService.prepareSignInSync]);判斷完成前帳戶頁持續顯示本視圖
  /// (見 [signInInProgressProvider]),結束後才切到已登入畫面。
  ///
  /// 判斷完成後在背景套用(拉 / 合併 / 推,不詢問)。本視圖此時可能已
  /// dispose,所以 ref / context 衍生的物件都在開始前先抓住。
  Future<void> _signIn(
    Future<void> Function(AuthService auth) action, {
    String? failureMessage,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final auth = _auth;
    final sync = ref.read(syncServiceProvider);
    final signingIn = ref.read(signInInProgressProvider.notifier);

    SignInSyncPlan? plan;
    signingIn.state = true;
    final bool ok;
    try {
      ok = await _run(() async {
        await action(auth);
        if (auth.currentUser == null) return; // Google 選帳號時取消。
        plan = await sync.prepareSignInSync();
      }, failureMessage: failureMessage);
    } finally {
      signingIn.state = false;
    }
    if (!ok || auth.currentUser == null) return;
    showAppToast(l10n.account_sign_in_success);

    final p = plan;
    if (p == null) return;
    await sync.applySignInSync(p);
  }

  /// 寄送密碼重設信。
  Future<void> _resetPassword() async {
    final l10n = AppLocalizations.of(context)!;
    final email = _email.text.trim();
    if (email.isEmpty) return;
    final ok = await _run(() => _auth.sendPasswordReset(email));
    logAnalyticsAction(
      AccountAction.passwordResetRequest,
      result: ok ? AnalyticsResult.success : AnalyticsResult.failure,
    );
    if (ok) _showMessage(l10n.account_reset_sent);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Stack(
      children: [
        _signInList(l10n),
        // 處理中時以半透明遮罩疊在整頁上方,同時擋住重複操作。
        if (_busy)
          Positioned.fill(
            child: AbsorbPointer(
              child: ColoredBox(
                color: Theme.of(
                  context,
                ).colorScheme.scrim.withValues(alpha: 0.32),
                child: const Center(child: CircularProgressIndicator()),
              ),
            ),
          ),
      ],
    );
  }

  Widget _signInList(AppLocalizations l10n) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Theme(
      // 表單輸入框(含國碼下拉)共用:圓角矩形、填底、以 hint 取代浮動標籤。
      data: theme.copyWith(inputDecorationTheme: _inputTheme(theme)),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        children: [
          // 頂部置中的 app logo(深 / 淺色各一張,同關於頁)。
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: Colors.transparent,
              backgroundImage:
                  (theme.brightness == Brightness.dark
                          ? Assets.icon.appLogoDark
                          : Assets.icon.appLogoPng)
                      .provider(),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.account_sign_in,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.account_signed_out_message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.outline,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // 登入方式選項:Google → 手機 OTP → Email。
          SignInButton(
            icon: Assets.icon.google.svg(width: 20, height: 20),
            label: l10n.account_sign_in_google,
            onPressed: _busy ? null : _signInGoogle,
          ),
          const SizedBox(height: 12),
          // Facebook 登入暫時隱藏(Meta App / Firebase Console 尚未設定),
          // 啟用方式見 tasks/auth-supported-methods.md;啟用時比照其他選項
          // 加一顆呼叫 `_auth.signInWithFacebook` 的 SignInButton。
          SignInButton(
            icon: const Icon(Icons.sms_rounded, size: 22),
            label: l10n.account_method_phone,
            selected: _method == _Method.phone,
            onPressed: _busy ? null : () => _select(_Method.phone),
          ),
          const SizedBox(height: 12),
          SignInButton(
            icon: const Icon(Icons.mail_rounded, size: 22),
            label: l10n.account_method_email,
            selected: _method == _Method.email,
            onPressed: _busy ? null : () => _select(_Method.email),
          ),
          // 選擇手機 / Email 後,輸入表單才在選項下方展開;再點一次收合。
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: switch (_method) {
              _Method.none => const SizedBox(width: double.infinity),
              _Method.phone => _formSection(
                SignInPhoneForm(
                  phoneController: _phone,
                  smsCodeController: _smsCode,
                  dialCode: _dialCode,
                  onDialCodeChanged: (c) => setState(() => _dialCode = c),
                  codeSent: _verificationId != null,
                  busy: _busy,
                  onSendCode: _sendOtp,
                  onVerifyCode: _verifyOtp,
                ),
              ),
              _Method.email => _formSection(
                SignInEmailForm(
                  emailController: _email,
                  passwordController: _password,
                  busy: _busy,
                  onSignIn: _signInEmail,
                  onResetPassword: _resetPassword,
                ),
              ),
            },
          ),
        ],
      ),
    );
  }

  /// 展開的表單區塊:上方先放「或」分隔線。
  Widget _formSection(Widget form) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 24),
        const SignInOrDivider(),
        const SizedBox(height: 24),
        form,
      ],
    );
  }

  /// 輸入框樣式:圓角矩形、卡片底色填滿、細灰外框,聚焦時外框轉為淡主題色。
  InputDecorationTheme _inputTheme(ThemeData theme) {
    final scheme = theme.colorScheme;
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(SignInButton.radius),
      borderSide: BorderSide(color: color),
    );
    return InputDecorationTheme(
      filled: true,
      fillColor: AppTheme.cardColor(scheme),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      hintStyle: theme.textTheme.bodyLarge?.copyWith(
        color: scheme.outline,
        fontWeight: FontWeight.w500,
      ),
      border: border(scheme.outlineVariant),
      enabledBorder: border(scheme.outlineVariant),
      disabledBorder: border(scheme.outlineVariant.withValues(alpha: 0.5)),
      focusedBorder: border(scheme.primary.withValues(alpha: 0.6)),
    );
  }
}
