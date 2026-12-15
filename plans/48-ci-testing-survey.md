# 48 — CI 測試方案調查(模擬器 / 真機)

研究日期:2026-12-14(方案 B 於 2026-12-15 改寫)。價格與配額來自各家官方頁面當下的內容,動手前請再確認一次。

這份是各方案的調查與比較;現階段實際要做的方案見 `plans/49-ci-github-runner-integration-tests.md`。

## 結論

1. **先補最便宜的一步**:現在沒有任何 push / PR 的 CI,`flutter analyze` 與 `flutter test`
   只在打 tag 出版時才跑。先加一個 push / PR workflow 跑這兩個,不需要任何裝置。
2. **第二步用模擬器**:在 GitHub Actions 上開 Android 模擬器跑少量整合測試(smoke test)。
   repo 是公開的,標準 runner 免費且不限分鐘數,成本只有維護時間。
3. **真機不排進每次的 CI**:Firebase Test Lab 已宣布停用(2027-09-30 完全關閉),
   接手的 Developer Device Platform 要綁計費、按分鐘收費,只當付費備案。
   改成兩條路:自動化的部分去申請 BrowserStack 的開源專案方案(免費);
   廠牌問題(vivo 等)用 Android Device Streaming 的夥伴機房手動連真機驗證。
   兩者都不行時,退回「出版前用自己的手機照清單手動測」。

## 現況

- CI 只有三個 workflow:`release.yml`(打 `vX.Y.Z` tag)、`patch.yml`(打 `patch-N-vX.Y.Z` tag)、
  `store-listing.yml`。前兩個在建置前會跑 `flutter analyze` 與 `flutter test`。
- **沒有 push / PR 觸發的 CI**:測試壞了要到出版那一刻才知道。
- 測試全部是不需要裝置的:`test/` 下 45 個檔案,其中畫面測試 359 個案例(plan 47),
  用 fake 取代資料庫、播放器、權限。
- 沒有 `integration_test/` 目錄,也沒有 `integration_test` 相依。
- 只出 Android(Play Store + Shorebird);`ios/` 目錄存在但沒有出版流程。
- repo 是 **public**;`google-services.json` 已在 repo 裡,CI 不需要額外的 secret 就能建置 debug 版。

## 三個層級在測什麼

| 層級 | 跑在哪 | 測得到 | 測不到 |
|---|---|---|---|
| Widget 測試(現有) | Dart VM,無裝置 | 畫面邏輯、排序、導頁、狀態 | 原生 plugin、真的資料庫檔、權限對話框、音訊播放 |
| 模擬器整合測試 | Android 模擬器 | 上面那些 + plugin 真的呼叫原生、drift 開真的 SQLite、Isar → drift 匯入、MediaStore 掃描、just_audio 真的播放、通知與前景服務能不能起來 | 廠牌客製系統的行為、真實效能、耳機 / 藍牙 / 來電中斷 |
| 真機測試 | 雲端或自己的實體手機 | 再加上真實硬體的效能、部分廠牌差異 | 雲端機型有限;長時間背景行為很難自動化 |

現有的 widget 測試把原生那一層全部換成 fake,所以**最大的盲區是「app 在真的 Android 上起不起得來、
資料庫遷移會不會壞、音樂掃不掃得到、播不播得出來」**。這一塊模擬器就能補。

## 方案比較

### A. GitHub Actions + Android 模擬器

做法:`ubuntu-latest` 上開 KVM,用 `reactivecircus/android-emulator-runner` 啟動 AVD,
執行 `flutter test integration_test`。

優點:
- **免費**:公開 repo 的標準 runner 免費且不限用量,Linux runner 為 4 vCPU / 16 GB。
- 跟現有 CI 在同一個地方,不用另外開帳號、不用管金鑰。
- 可以指定 API level 做矩陣(例如 minSdk 24 與最新版各一)。
- AVD 可以用 `actions/cache` 快取 snapshot,第二次之後開機快很多。
- 環境乾淨、可重現:每次都是全新的模擬器。

缺點:
- **慢**:開模擬器 + 建置 debug APK + 跑測試,一輪估計 10–20 分鐘(未實測),
  不適合每次 push 都跑全部。
- **容易不穩(flaky)**:模擬器開機逾時、動畫、時序問題會造成偶發失敗,需要重試機制與持續維護。
- 是 x86_64 的 AOSP 映像:測不到 vivo / 小米 / 三星等廠牌系統的行為。
- `ffmpeg_kit_flutter_new` 這類帶原生函式庫的套件要確認有 x86_64 版本,否則在模擬器上會起不來(待驗證)。
- snapshot 快取跟模擬器版本綁在一起,版本變了會失效或還原失敗,要鎖版本。

### B. Developer Device Platform(Google Cloud)—— 付費備案

Firebase Test Lab 的接班者。Test Lab 已宣布停用,**2027-09-30 完全關閉**(主控台與 API 都會停),
所以不在 Test Lab 上蓋流程,要用 Google 的裝置機房就直接用 Developer Device Platform(以下簡稱 DDP)。

它和 GitHub runner 不是同一層的東西:runner 是跑 workflow 的機器,DDP 是被測試的裝置。
做法是 runner 建出 app APK 與 androidTest APK,再送到 DDP 的裝置上執行,結果在 Google Cloud console 看。

功能:
- **Device Run**:在機房的實體機或虛擬裝置上跑自動化測試(對應原本 Test Lab 的測試執行)。
- **Device Streaming**:遠端連到實體手機手動操作,見 C2。
- Device Catalog(查可用機型)、給 AI coding agent 找裝置與預約裝置用的 agent skills。

價格(按秒計費、最少 1 分鐘;2026-12-15 查詢,數字取自搜尋結果對官方產品頁的摘要,動手前再確認):

| 項目 | 到 2027-04-30 | 2027-04-30 之後 | 月訂閱(每個裝置名額) |
|---|---|---|---|
| 實體機跑測試 | 0.083 美元 / 分鐘(約 5 美元 / 小時) | 0.20 美元 / 分鐘(12 美元 / 小時) | 250 美元起 |
| 模擬器跑測試 | 0.017 美元 / 分鐘(約 1 美元 / 小時) | 0.06 美元 / 分鐘(3.6 美元 / 小時) | 200 美元起 |
| Device Streaming(實體機) | 0.15 美元 / 分鐘 | 0.20 美元 / 分鐘 | 250 美元起 |

以一輪 15 分鐘估算(未實測):實體機現在約 1.25 美元、2027-04-30 之後約 3 美元;
模擬器現在約 0.26 美元、之後約 0.90 美元。

優點:
- 實體機與虛擬裝置都有,按分鐘計費,出版前跑一輪的金額可控。
- 專案已經在用 Firebase / Google Cloud,不用另外開別家的帳號。
- 2027-04-30 之前的實體機單價比 AWS Device Farm(0.17 美元 / 分鐘)便宜一半。
- 和 Device Streaming 是同一個平台,自動化與手動驗證可以共用一套設定。

缺點:
- 專案**必須開啟計費**才能用(Test Lab 原本不開計費也有免費額度);DDP 有沒有免費額度,官方文件沒有寫。
- **2027-04-30 之後漲價**:實體機約 2.4 倍、模擬器約 3.5 倍,之後實體機比 AWS Device Farm 貴。
- DDP 的模擬器要錢,方案 A 的模擬器免費,所以模擬器測試沒有理由放在這裡。
- 一樣要補 `android/app/src/androidTest/` 的入口、另外建 androidTest APK,並在 GitHub 放 GCP 的服務帳號金鑰。
- Device Run 怎麼跑 Flutter 的 `integration_test`、機房有哪些廠牌的實體機可以跑自動化測試,都還沒確認。
- 回饋慢(上傳 + 排隊 + 執行),只適合出版前跑。

定位:不排進每次的 CI。自動化真機的首選仍是免費的 C1;C1 沒通過、又真的需要自動化真機時,
它和 C3 是兩個按分鐘付費的備案。

### C. 其他真機來源

#### C1. BrowserStack App Automate(開源專案方案)—— 自動化真機的首選

做法:建出 app APK 與 androidTest APK,上傳後用它的 builds API 執行;
官方直接支援 Flutter 的 `integration_test`,階段 1 寫的案例可以原樣拿去跑。

優點:
- 有開源專案方案,官網寫的是開源專案可免費、不限量使用(要申請,資格與現行條款待確認)。
  這個 repo 是公開的,有機會符合。
- 機型多(含三星、小米、OPPO、vivo 等廠牌的實體機,實際清單待確認)。
- 附錄影、log、截圖。
- 不用換測試框架。

缺點:
- 要申請、要等審核,不保證通過;通常會要求在 README 放它的標誌。
- 沒通過的話是付費服務,對個人專案偏貴。
- 一樣要補 `android/app/src/androidTest/` 的入口、另外建 androidTest APK,並在 GitHub 放它的帳號金鑰。
- 回饋慢(上傳 + 排隊 + 執行),只適合出版前跑。
- 測試音檔要另外想辦法帶進裝置(待驗證)。

#### C2. Android Device Streaming(夥伴機房)—— 手動驗證廠牌問題的首選

從 Android Studio 直接連到機房裡的實體手機,用 adb 部署、手動操作。
夥伴機房包含 Samsung、Xiaomi、OPPO、OnePlus、**vivo**、Transsion 等廠牌。

優點:
- **有 vivo**,是唯一能直接對上「vivo 滑掉 app 約 60 秒後切線」這類問題的來源。
- 每個專案每月 30 分鐘免費;超過後每分鐘 0.15 美元,2027-04-30 之後 0.20 美元(見方案 B 的價格表)。
- 不用寫任何測試,就是遠端操作一台真機。

缺點:
- **是手動的,不是 CI**:不能排進 workflow。
- 它屬於 Developer Device Platform 的一部分(本身沒有被停用),
  但 Test Lab 搬家之後每月 30 分鐘免費額度與是否要開計費會不會變,目前不確定。
- 夥伴機房要由 Firebase 專案的擁有者在 Google Cloud Console 逐一啟用。
- 遠端串流有延遲,測不了音質、耳機、藍牙。

#### C3. AWS Device Farm

- 一次性的免費試用 1,000 裝置分鐘,用完後每裝置分鐘 0.17 美元;或每個裝置槽每月 250 美元不限量。
- 優點:按分鐘計費,出版前跑一輪 10 分鐘 × 2 台大約 3.4 美元,金額可控。
- 缺點:免費試用是一次性的,之後就是付費;要開 AWS 帳號、管金鑰;
  Flutter `integration_test` 要包成 instrumentation 測試上傳,設定不比 BrowserStack 簡單。

#### C4. Samsung Remote Test Lab

- 註冊三星開發者帳號即可免費使用,可遠端操作 Galaxy 手機、平板、摺疊機,支援 adb 與錄影。
- 優點:免費;三星是市占最高的 Android 廠牌。
- 缺點:只有三星;以手動操作為主,不適合排進 CI。

#### C5. Maestro Cloud

- 用 YAML 寫流程、黑箱點畫面。官方標價 Android 每台每月 250 美元,不採用。
- Maestro 本體開源免費,需要時可以在方案 A 的模擬器上跑,不必買雲端。

### D. 自己的手機當 self-hosted runner

把一台接著實體手機的電腦註冊成 GitHub self-hosted runner。

優點:可以用自己手上的 vivo 等機型,測到真正遇過問題的環境;不用付雲端費用。

缺點:
- **公開 repo 不建議用 self-hosted runner**:任何人開 PR 都可能在你的機器上執行程式碼。
  要用的話只能限制在手動觸發或 tag 觸發。
- 電腦要一直開著、手機要一直接著,壞了要自己修。
- 手機狀態不乾淨(殘留資料、系統更新跳出對話框),比模擬器更不穩。

## 一眼比較

| | A. Actions 模擬器 | B. DDP Device Run | C1. BrowserStack 開源方案 | C2. Device Streaming | C3. AWS Device Farm | C4. Samsung RTL | D. 自己的手機 |
|---|---|---|---|---|---|---|---|
| 費用 | 免費 | 實體機 0.083 美元 / 分鐘,2027-04-30 後 0.20 | 通過申請則免費 | 每月 30 分鐘免費 | 試用後 0.17 美元 / 分鐘 | 免費 | 硬體與電費 |
| 可自動化 | 可 | 可 | 可 | 不可(手動) | 可 | 幾乎不可 | 可(限手動 / tag 觸發) |
| 設定難度 | 中 | 中偏高 | 中偏高 | 低 | 高 | 低 | 高 |
| 廠牌系統 | 測不到 | 實體機,廠牌清單待確認 | 機型多 | 含 vivo 等夥伴機房 | 機型多 | 只有三星 | 自己有的機型 |
| 適合的頻率 | PR 合併前 / 每晚 | 出版前 | 出版前 | 查特定問題時 | 出版前 | 查三星問題時 | 出版前手動 |

Firebase Test Lab 已宣布停用(2027-09-30 關閉),不列入;B 欄是接手它的 Developer Device Platform。

## 這個專案的特殊考量

- **音樂檔從哪來**:app 讀的是 MediaStore。測試要先把小的測試音檔放進裝置
  (`adb push` 到 `/sdcard/Music` 後觸發媒體掃描),否則曲庫永遠是空的。
  模擬器上可以在 workflow 裡直接下 adb 指令;雲端真機要看各家怎麼帶檔案進裝置(待驗證),
  帶不進去的話就改成把一個很小的測試音檔包在測試 APK 裡,啟動時寫進 MediaStore。
- **權限**:`READ_MEDIA_AUDIO`、`POST_NOTIFICATIONS` 的系統對話框不屬於 Flutter 畫面,
  `integration_test` 點不到。模擬器上用 `adb shell pm grant` 先給;或改用 Patrol 這類能操作原生畫面的框架。
- **Firebase**:整合測試會真的初始化 Firebase。登入、同步、AI 歌詞這些連後端的功能不要放進 CI,
  否則會吃配額、也會因為網路而不穩;App Check 在測試裝置上需要 debug token。
- **vivo 背景切線問題**(滑掉 app 約 60 秒後長連線被切):這是最想用真機驗證的一類問題,
  但它要「把 app 滑掉再等一分鐘」,而且只發生在特定廠牌,自動化很難做。
  **這類問題靠 CI 真機測試解決的機會不高**,比較實際的是用 Android Device Streaming
  連 vivo 機房的真機手動重現(C2),加上手動測試清單與 Crashlytics。
- **Shorebird**:patch 的內容是 Dart 程式碼,widget 測試就涵蓋得到;整合測試主要保護的是 release 建置。

## 建議的分階段做法

### 階段 0:push / PR 的基本檢查(建議先做)

- 新增 `.github/workflows/ci.yml`,在 push 到 `master` 與 PR 時跑
  `flutter pub get` → `flutter gen-l10n` → `flutter analyze` → `flutter test`。
- 沿用 `release.yml` 的 Flutter 版本與 Java 設定。
- 成本:免費,一輪約幾分鐘。**這一步的效益遠大於後面兩步。**

### 階段 1:模擬器 smoke test

- 加 `integration_test` 相依與 `integration_test/` 目錄,先寫 3–5 個案例:
  1. app 冷啟動到媒體庫頁,不當機。
  2. 放一個測試音檔 → 掃描後出現在歌曲清單。
  3. 點曲目 → 真的開始播放(播放位置會前進)、mini player 出現。
  4. 建立播放清單 → 殺掉 app 重開 → 清單還在(驗證 drift 真的寫進檔案)。
  5. 帶著舊版 Isar 資料檔啟動 → 匯入 drift 後資料還在(drift 遷移的保護網,見 plan 46)。
- workflow 用 `reactivecircus/android-emulator-runner`,先開 KVM、快取 AVD。
- 觸發時機:PR 合併到 `master` 前,或每晚排程;不要每次 push 都跑。
- 失敗時上傳 logcat 與截圖當 artifact。

### 階段 2:出版前的真機檢查(可選)

依序嘗試,前一個不行才往下:

1. **申請 BrowserStack 開源專案方案**。通過的話,在 `release.yml` 建置完成後把 APK 送去
   跑階段 1 的同一組案例,挑一台 Pixel、一台三星、一台中國廠牌的機型。
   先設成「失敗只警告、不擋出版」,觀察幾個版本的穩定度再決定要不要變成必過。
2. **沒通過**:不買付費方案。出版前照手動測試清單在自己的手機上跑一遍;
   需要別的廠牌時用 Android Device Streaming(vivo 等)或 Samsung Remote Test Lab 手動驗證。
3. 真的需要自動化真機、又沒有免費來源時,才考慮按分鐘付費的服務:
   先用掉 AWS Device Farm 一次性的 1,000 分鐘試用;之後比單價,
   2027-04-30 之前 Developer Device Platform 較便宜(0.083 對 0.17 美元 / 分鐘),
   之後 AWS Device Farm 較便宜(0.17 對 0.20 美元 / 分鐘)。

手動測試清單(另開文件)至少包含:冷啟動、掃描音樂、播放 / 暫停 / 切歌、鎖定畫面與通知控制、
滑掉 app 後繼續播放、耳機拔除、從舊版升級後資料還在。

### 不建議現在做

- Firebase Test Lab 的自動化測試:2027-09-30 就要關了。
- 把 Developer Device Platform 排進每次的 CI:要綁計費、按分鐘收費,2027-04-30 之後還會漲價;
  只留作階段 2 的付費備案。
- 付費的雲端真機服務(Maestro Cloud、BrowserStack 付費方案):目前沒有需要多機型矩陣的證據。
- self-hosted runner:repo 是公開的,風險與維護成本都不划算。
- iOS 模擬器:沒有 iOS 出版流程。

## 待確認

- 模擬器一輪實際要多久、偶發失敗率多高(要實際跑幾次才知道)。
- `ffmpeg_kit_flutter_new`、`on_audio_query`、`sqlite3` 在 x86_64 模擬器上能不能正常載入。
- BrowserStack 開源專案方案的現行資格與條款(查到的說明多是 2018 年的),以及個人的公開 app repo 會不會通過。
- BrowserStack 上有哪些 vivo / 小米實體機型、怎麼帶測試音檔進裝置。
- Developer Device Platform 的價格以官方產品頁為準(目前的數字取自搜尋摘要),以及它有沒有免費額度。
- Developer Device Platform 的 Device Run 怎麼跑 Flutter `integration_test`、有哪些廠牌的實體機。
- Android Device Streaming 每月 30 分鐘的免費額度,在 Test Lab 停用後會不會變、要不要開計費。
- AWS Device Farm 的免費試用現在是 1,000 還是 250 分鐘(官方頁面寫 1,000 是限時加碼)。
- 要不要引入 Patrol 來處理權限對話框與通知,還是用 adb 預先授權就夠。

## 參考資料

- [GitHub-hosted runners 規格與公開 repo 免費說明](https://docs.github.com/en/actions/reference/runners/github-hosted-runners)
- [GitHub Actions 用量與計費](https://docs.github.com/billing/managing-billing-for-your-products/managing-billing-for-github-actions)
- [GitHub:Linux runner 支援 Android 硬體加速](https://github.blog/changelog/2023-02-22-hardware-accelerated-android-virtualization-on-actions-windows-and-linux-larger-hosted-runners/)
- [ReactiveCircus/android-emulator-runner](https://github.com/ReactiveCircus/android-emulator-runner)
- [Firebase Test Lab 停用與搬遷說明](https://firebase.google.com/docs/test-lab/migrate)
- [Firebase Test Lab 搬遷 FAQ(計費、價格期限)](https://firebase.google.com/docs/test-lab/migrate-faq)
- [Developer Device Platform 產品頁與價格](https://cloud.google.com/products/developer-device-platform#pricing)
- [Developer Device Platform:從 Test Lab 搬到 Device Run](https://docs.cloud.google.com/developer-device-platform/device-run/migrate)
- [Test Lab 用量、配額與價格(含 Device Streaming 免費分鐘數)](https://firebase.google.com/docs/test-lab/usage-quotas-pricing)
- [Flutter integration_test README](https://flutter.googlesource.com/mirrors/flutter/+/HEAD/packages/integration_test/)
- [BrowserStack App Automate:Flutter 整合測試](https://www.browserstack.com/docs/app-automate/flutter)
- [BrowserStack 開源專案方案公告](https://www.browserstack.com/press/browserstack-announces-its-open-source-program-to-drive-community-innovation)
- [Android Device Streaming](https://developer.android.com/studio/run/android-device-streaming)
- [Android Device Streaming 夥伴機房公告](https://android-developers.googleblog.com/2025/08/test-with-android-device-streaming-now-with-android-partner-device-labs.html)
- [AWS Device Farm 價格](https://aws.amazon.com/device-farm/pricing)
- [Samsung Remote Test Lab](https://developer.samsung.com/remotetestlab)
- [Maestro 價格](https://maestro.dev/pricing)
