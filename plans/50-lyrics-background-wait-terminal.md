# 背景歌詞服務留到任務終態才收(監聽 Firestore + 發通知)

## 背景

前景服務(`LyricsBackgroundService`)原本在 callable 回「已排隊」後就 stop,
真正完成的通知只靠 main isolate 的 `LyricsPendingSyncService` 監聽 Firestore。
app 被滑掉後沒有人在聽,要等下次開 app 才補存歌詞、補發通知。

plan 28 把「前景服務留著等終態」列為不做(改走 FCM);FCM 尚未實作,
這裡先採用留著等的做法。之後若做 FCM,兩者可並存(收尾有去重)。

## 做法

1. **服務涵蓋整個任務**:背景 isolate(`lyricsBackgroundMain`)跑完
   壓縮 → 上傳 → callable 後不 stop,改為等
   `user/{uid}/lyrics/{jobId}` 轉 `done` / `failed`。
2. **`snapshots()` 即時監聽為主,30 秒一次的伺服器讀取為後備**
   (`LyricsJobResultWatcher`):vivo 實測會切斷滑掉後長時間靜默的連線,
   監聽串流會自動重連,但沒實測過;後備的短請求確定不受影響。
   單次失敗(斷網 / 逾時)不中斷,下一輪再試。
3. **終態收尾在背景 isolate 完成**:寫回歌詞 / 清任務記號
   (`LyricsJobResultApplier`)、從 SharedPreferences 移除待同步紀錄、
   經 `stop` 帶文字發結果通知(有聲音 / 震動)。
4. **與 main isolate 去重**:`LyricsPendingSyncService` 仍在監聽同一份文件。
   兩邊都經 `LyricsJobResultApplier.apply`,以歌詞列上的 `jobId` 當
   「還沒人收尾」的記號,後到的一方回 `alreadyHandled`,不重複寫入與通知。
5. **事件協定**新增兩種:
   - `submitted`:請求已送出,`LyricsBackgroundRunner.run()` 在這時返回
     (controller / UI 的「已發出請求」階段語意不變),服務繼續等。
   - `finished`:服務結束但結果不是它處理的(逾時 / main 已收尾)。
6. **逾時**:Dart 端送出後最多等 20 分鐘,逾時留一則靜音的「已送出請求」
   通知、待同步紀錄不動,由 `LyricsPendingSyncService` 在下次開 app 補回。
   native 安全網 30 分鐘、runner watchdog 35 分鐘。
7. **取消**:送出後通知列的取消仍可按;只取消本機等待並清本機記號,
   後端已在跑的工作不受影響(與原本 app 內取消一致)。app 內取消改由
   native 比對 trackId,app 重啟後也取消得到還在等結果的服務。
8. **`lyricsActiveJobProvider` 改為只看待同步清單**:服務現在會跑好幾分鐘,
   再用「服務執行中」判斷會讓別首歌也顯示處理中。

## 未驗證 / 風險

- 實機(尤其 vivo 滑掉 app 後)監聽是否持續收得到,需實測 logcat
  `[LyricsJobResultWatcher]`:結果是由 `snapshot` 還是 `fallback` 拿到。
- 前景服務常駐通知會多停留到後端做完(數分鐘)。
- process 被系統強殺時仍退回「下次開 app 補回」。
