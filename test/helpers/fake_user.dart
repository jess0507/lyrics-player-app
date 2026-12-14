import 'package:firebase_auth/firebase_auth.dart';

/// 測試用的登入使用者:只有畫面會讀的幾個欄位。
/// 沒實作到的成員被呼叫時直接丟錯,提醒補上。
class FakeUser implements User {
  FakeUser({
    this.uid = 'uid-1',
    this.isAnonymous = false,
    this.displayName,
    this.email,
    this.phoneNumber,
  });

  @override
  final String uid;

  @override
  final bool isAnonymous;

  @override
  final String? displayName;

  @override
  final String? email;

  @override
  final String? phoneNumber;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('FakeUser 尚未實作 ${invocation.memberName}');
}
