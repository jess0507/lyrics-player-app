import 'dart:async';

import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/auth/google_sign_in_provider.dart';

/// 必須與 Cloud Functions 部署的 region(`functions/main.py` 的 `_REGION`)一致。
const _functionsRegion = 'asia-east1';

/// Firebase Authentication 封裝：Email/密碼 / 手機 OTP / Google / Facebook。
class AuthService {
  AuthService(this._auth, this._functions, this._googleSignIn);

  final FirebaseAuth _auth;
  final FirebaseFunctions _functions;

  /// 與 Drive 備份連結共用的實例(見 googleSignInProvider)。
  final GoogleSignIn _googleSignIn;

  User? get currentUser => _auth.currentUser;
  Stream<User?> authStateChanges() => _auth.authStateChanges();

  /// 登入失敗時代表「帳號可能不存在」的 code。新版 SDK 為避免帳號列舉,
  /// 帳號不存在與密碼錯誤一律回報 invalid-credential,舊版才分得出來。
  static const _maybeNoAccountCodes = {
    'invalid-credential',
    'user-not-found',
    'INVALID_LOGIN_CREDENTIALS',
  };

  /// 以 email/密碼登入;帳號不存在時直接以同一組帳密註冊並登入
  /// (登入與註冊共用同一個入口)。
  ///
  /// 先試登入;失敗原因可能是帳號不存在時改試註冊。註冊回報
  /// email-already-in-use 表示帳號其實存在、是密碼錯,丟回原本的登入錯誤;
  /// 其他註冊錯誤(如 weak-password)照丟。
  Future<void> signInWithEmail(String email, String password) async {
    final UserCredential credential;
    try {
      credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (signInError) {
      if (!_maybeNoAccountCodes.contains(signInError.code)) rethrow;
      final UserCredential created;
      try {
        created = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'email-already-in-use') throw signInError;
        rethrow;
      }
      logAnalyticsSignIn(created, AnalyticsSignInMethod.email);
      return;
    }
    logAnalyticsSignIn(credential, AnalyticsSignInMethod.email);
  }

  /// 寄送密碼重設信。
  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email);

  /// Google 登入。需在 Firebase Console 設定 SHA-1 並產生 OAuth client，否則會失敗。
  ///
  /// 先清掉既有 Google session 再 signIn,帳號選擇器才會每次都出現
  /// (session 可能是 Drive 備份連結留下的;signOut 不撤銷授權,
  /// 選同一個帳號時備份照常可用,選別的帳號時由 GoogleDriveAccount
  /// 比對 email 後標記需重新連結)。
  Future<void> signInWithGoogle() async {
    await _googleSignIn.signOut();
    final account = await _googleSignIn.signIn();
    if (account == null) return; // 使用者取消
    final auth = await account.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: auth.accessToken,
      idToken: auth.idToken,
    );
    logAnalyticsSignIn(
      await _auth.signInWithCredential(credential),
      AnalyticsSignInMethod.google,
    );
  }

  /// Facebook 登入。走 Firebase 內建的 provider 流程(開啟系統瀏覽器),
  /// 不需 Facebook SDK;需在 Firebase Console 啟用 Facebook 登入方式
  /// (填入 Meta App ID / App Secret),否則會失敗。
  Future<void> signInWithFacebook() async {
    try {
      logAnalyticsSignIn(
        await _auth.signInWithProvider(FacebookAuthProvider()),
        AnalyticsSignInMethod.facebook,
      );
    } on FirebaseAuthException catch (e) {
      // 使用者中途關閉瀏覽器視為取消,不視為錯誤。
      if (e.code == 'web-context-canceled' || e.code == 'canceled') return;
      rethrow;
    }
  }

  /// 手機簡訊 OTP:寄送驗證碼。需在 Firebase Console 啟用 Phone 登入方式。
  ///
  /// 回傳由 `codeSent` 回呼取得的 verificationId,供 [signInWithSmsCode] 使用。
  /// [onAutoVerified] 在部分 Android 裝置自動帶入驗證碼時直接完成登入。
  Future<String> sendPhoneOtp(
    String phoneNumber, {
    void Function()? onAutoVerified,
  }) async {
    final completer = Completer<String>();
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (credential) async {
        logAnalyticsSignIn(
          await _auth.signInWithCredential(credential),
          AnalyticsSignInMethod.phone,
        );
        onAutoVerified?.call();
      },
      verificationFailed: (e) {
        if (!completer.isCompleted) completer.completeError(e);
      },
      codeSent: (verificationId, _) {
        if (!completer.isCompleted) completer.complete(verificationId);
      },
      codeAutoRetrievalTimeout: (verificationId) {
        if (!completer.isCompleted) completer.complete(verificationId);
      },
    );
    return completer.future;
  }

  /// 以收到的簡訊驗證碼([smsCode])配合 [verificationId] 完成登入。
  Future<void> signInWithSmsCode(String verificationId, String smsCode) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    logAnalyticsSignIn(
      await _auth.signInWithCredential(credential),
      AnalyticsSignInMethod.phone,
    );
  }

  /// 只登出 Firebase,不登出 Google session:同一個 GoogleSignIn 實例也
  /// 承載 Google Drive 備份連結(見 GoogleDriveAccount),連帶登出會讓
  /// 背景備份到下次啟動前都拿不到 token。帳號選擇器由
  /// [signInWithGoogle] 登入前清 session 保證出現,不靠這裡。
  Future<void> signOut() => _auth.signOut();

  /// 只刪除使用者的雲端資料(Firestore `user/{uid}`),保留登入帳號。
  ///
  /// 由 Cloud Function `delete_account_data` 以 Admin SDK 執行。
  Future<void> deleteAccountData() async {
    await _functions.httpsCallable('delete_account_data').call();
  }

  /// 刪除使用者雲端資料後刪除其 Firebase Auth 帳號,最後在本地登出。
  ///
  /// 由 Cloud Function `delete_account` 以 Admin SDK 執行,避免 client 端
  /// `currentUser.delete()` 需要近期重新登入而失敗。
  Future<void> deleteAccount() async {
    await _functions.httpsCallable('delete_account').call();
    await signOut();
  }
}

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(
    FirebaseAuth.instance,
    FirebaseFunctions.instanceFor(region: _functionsRegion),
    ref.watch(googleSignInProvider),
  );
});
