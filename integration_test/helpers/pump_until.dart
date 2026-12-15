import 'package:flutter_test/flutter_test.dart';

/// 整合測試用的等待工具。
///
/// 真的 app 裡有轉不停的動畫(loading 圈、播放中的指示器、跑馬燈曲名),
/// `pumpAndSettle` 等不到畫面靜下來,所以一律改成「每隔一小段時間 pump 一次,
/// 直到條件成立或逾時」。
extension PumpUntil on WidgetTester {
  /// 反覆 pump 直到 [condition] 成立;超過 [timeout] 就讓測試失敗,
  /// 失敗訊息帶上 [reason] 方便從 log 看出卡在哪。
  Future<void> pumpUntil(
    bool Function() condition, {
    required String reason,
    Duration timeout = const Duration(seconds: 30),
  }) async {
    final deadline = DateTime.now().add(timeout);
    while (!condition()) {
      if (DateTime.now().isAfter(deadline)) {
        fail('等了 ${timeout.inSeconds} 秒仍未成立:$reason');
      }
      await pump(const Duration(milliseconds: 200));
    }
  }

  /// 反覆 pump 直到 [finder] 找得到東西。
  Future<void> pumpUntilFound(
    Finder finder, {
    required String reason,
    Duration timeout = const Duration(seconds: 30),
  }) => pumpUntil(
    () => finder.evaluate().isNotEmpty,
    reason: reason,
    timeout: timeout,
  );

  /// 等到 [finder] 找得到、而且**真的點得到**才點下去。
  ///
  /// `tap` 只是對 widget 的中心送出點擊:widget 還在轉場 / 展開動畫中、被別的東西
  /// 蓋住或捲在畫面外時,點擊會落空(只印一行警告),之後才在別的地方逾時,
  /// 看不出真正的原因。這裡先捲到看得見,再反覆確認中心點擊得中才點;
  /// 一直點不到就直接失敗並說明是哪個目標。
  Future<void> tapWhenHittable(
    Finder finder, {
    required String reason,
    Duration timeout = const Duration(seconds: 30),
  }) async {
    await pumpUntilFound(
      finder,
      reason: '$reason(畫面上找不到要點的目標)',
      timeout: timeout,
    );
    final hittable = finder.hitTestable();
    final deadline = DateTime.now().add(timeout);
    while (hittable.evaluate().isEmpty) {
      if (DateTime.now().isAfter(deadline)) {
        fail('等了 ${timeout.inSeconds} 秒仍點不到:$reason(目標存在,但被蓋住或在畫面外)');
      }
      if (finder.evaluate().isNotEmpty) {
        await ensureVisible(finder.first);
      }
      await pump(const Duration(milliseconds: 200));
    }
    await tap(hittable.first);
    await pump();
  }

  /// 讓 app 實際跑 [duration] 這麼久(期間持續出畫面)。
  Future<void> pumpFor(Duration duration) async {
    final deadline = DateTime.now().add(duration);
    while (DateTime.now().isBefore(deadline)) {
      await pump(const Duration(milliseconds: 200));
    }
  }
}
