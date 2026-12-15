# 49 — 現階段方案:GitHub runner 上的 CI 與主要功能整合測試

擬定日期:2026-12-15。各方案的調查與比較見 `plans/48-ci-testing-survey.md`,這份只寫現階段要做的。

## 決定

1. **只用 GitHub runner**(`ubuntu-latest`,公開 repo 免費)。不用 Developer Device Platform、
   BrowserStack 等雲端真機;整合測試跑在 runner 自己開的 Android 模擬器上(plan 48 的方案 A)。
2. **push 就測**:push 到 `master` 與 PR 時跑 `flutter analyze` 與 `flutter test`。
3. **發版前必過**:`release.yml` 與 `patch.yml` 的建置要等測試(含整合測試)通過才開始,
   沒過就不建置、不上架、不出 patch。
4. **整合測試用真的 email 登入**:連到正式的 Firebase 專案 `seek-player-f724e`
   (專案只有這一個環境),用一個專用的測試帳號,帳密放 GitHub secret。
5. **先寫主要功能**:登入、歌曲清單、播放器。其他功能之後再補。

## 現況

- `test/` 下有 45 個檔案,都是 unit test 與 widget test,在 Dart VM 裡跑,不需要裝置與帳號。
- 沒有 `integration_test/` 目錄,`pubspec.yaml` 也沒有 `integration_test` 相依。
- 沒有 push / PR 觸發的 workflow;`flutter analyze` 與 `flutter test` 只在
  `release.yml`、`patch.yml` 建置前跑。
- 沒有 flavor、沒有 `--dart-define` 切環境,Firebase 只有 `seek-player-f724e` 一個專案。
- email 登入走 `AuthService.signInWithEmail`(`lib/core/auth/auth_service.dart`):
  **帳號不存在時會用同一組帳密自動註冊**。
- debug build 不上報 Crashlytics、Analytics 收集關閉,App Check 走 debug provider,
  所以整合測試用 debug build 跑不會污染正式的統計資料。

## Workflow 設計

### 新增 `.github/workflows/ci.yml`

| job | 觸發 | 內容 | 預估時間 |
|---|---|---|---|
| `check` | push 到 `master`、PR | `flutter pub get` → `flutter gen-l10n` → `flutter analyze` → `flutter test` | 幾分鐘 |
| `integration` | push 到 `master`、同 repo 的 PR、手動觸發 | 呼叫下面的可重用 workflow | 10–20 分鐘(未實測) |

- Flutter 版本、Java 設定沿用 `release.yml`(Flutter 3.44.2、Java 17)。
- `integration` **不在 fork 來的 PR 上跑**:repo 是公開的,fork 的 PR 拿不到 secret,登入測試一定失敗;
  也避免外部 PR 的程式碼碰到測試帳號。同一個 repo 的分支開的 PR 會跑,合併前就能看到結果。
- `integration` 排在 `check` 之後(`needs: check`),analyze 或 unit / widget test 沒過就不開模擬器。

### 新增 `.github/workflows/integration-test.yml`(可重用,`workflow_call`)

步驟:

1. checkout、設定 Java 與 Flutter、`flutter pub get`、`flutter gen-l10n`。
2. 開 KVM 權限(Linux runner 的硬體加速)。
3. 用 `reactivecircus/android-emulator-runner` 啟動模擬器:
   - API 34、x86_64、`google_apis` 映像(Firebase Auth 需要 Google Play services 的可能性,待驗證)。
   - 關動畫;AVD snapshot 用 `actions/cache` 快取,模擬器版本鎖定。
4. 在模擬器裡執行 `scripts/integration_test.sh`(本機也用同一支):
   - 先在模擬器外 `flutter build apk --debug`,進模擬器後 `adb install -g`,安裝時一併授予
     `READ_MEDIA_AUDIO`、`POST_NOTIFICATIONS`(系統權限對話框不是 Flutter 畫面,`integration_test` 點不到)。
     debug 版的套件名稱是 `com.js.seek_player.dev`。
   - `adb push` 測試音檔到 `/sdcard/Music` 並觸發媒體掃描,確認 MediaStore 查得到才往下。
   - `flutter test integration_test/smoke_test.dart`,帳密用 `--dart-define` 帶入。
5. 失敗時上傳 logcat 與截圖當 artifact(不上傳 APK,裡面有帳密);整個 job 設逾時,測試失敗自動重試一次。

「先裝 APK 授權、再跑 `flutter test`」能不能保留已授予的權限還沒驗證;不行的話改成在測試啟動前
由 workflow 另外下 `adb shell pm grant`,或引入 Patrol 操作原生對話框。

### 修改 `release.yml` 與 `patch.yml`

- 新增 `integration` job 呼叫 `integration-test.yml`。
- 既有的 build job 加上 `needs: integration`,整合測試沒過就不會開始建置。
- 既有的 `flutter analyze`、`flutter test` 步驟保留在 build job 裡。
- 代價:每次發版與出 patch 多等 10–20 分鐘(未實測)。

`scripts/release.sh` 與 `scripts/patch.sh` 不改:tag 照樣 push,擋關的是 workflow。

## 測試帳號與 secret

- 在 Firebase console 的 Authentication **先手動建立**一個專用的 email / 密碼帳號,只給 CI 用。
- GitHub repo secret:`SEEK_TEST_EMAIL`、`SEEK_TEST_PASSWORD`。
- 測試以 `--dart-define=TEST_EMAIL=... --dart-define=TEST_PASSWORD=...` 取得帳密,
  **不寫進 repo**(repo 是公開的)。
- 測試一開始先檢查兩個值非空,空的就直接失敗並說明原因。

要注意的地方:

- **自動註冊**:`signInWithEmail` 在帳號不存在時會註冊新帳號。secret 的 email 打錯不會失敗,
  而是在正式專案多出一個垃圾帳號。所以登入後要斷言顯示的 email 與預期相同,帳號也要先建好。
- **登入後的同步**:登入會觸發 `SyncService` 的登入同步(雲端有就拉、本機有就推、兩邊都有就合併)。
  測試帳號的雲端資料會隨著每次執行累積。做法:
  - 登入案例排在「建立任何本機資料」之前,並在案例結尾登出。
  - 測試帳號的雲端資料保持空的;會不會被測試推資料上去、要不要每次清,實作時確認。
- **不呼叫後端 callable**:AI 歌詞、自動對時不放進 CI,避免吃配額與 WhisperX 冷啟動造成不穩。
- **App Check**:debug provider 的 token 沒有註冊。目前 callable 是只警告不擋;
  Authentication 有沒有開 App Check enforcement 要確認,有開的話登入會被擋。

## 測試案例(第一批)

放在 `integration_test/smoke_test.dart`,整份是**一個** `testWidgets`,各步驟依序執行:
`main()` 會初始化背景播放服務與資料庫,同一個 process 裡不能啟動第二次。
每個步驟在 log 會印出名稱,失敗時看得出卡在哪一步。等待用的工具在 `integration_test/helpers/`。

實際的執行順序是 1 → 5 → 3 → 2 → 4 → 6 → 7 → 8:登入與登出排在播放之前,
播放產生的統計與最近播放才不會被同步到測試帳號的雲端。

| # | 功能 | 步驟 | 斷言 |
|---|---|---|---|
| 1 | 啟動 | 冷啟動 app | 停在 `/library`,沒有例外 |
| 2 | 登入 | 進 `/profile/account` → 輸入 email、密碼 → 按登入 | 出現使用者資訊畫面,顯示的 email 與 `TEST_EMAIL` 相同 |
| 3 | 登入失敗 | 用正確 email 配錯的密碼 | 顯示錯誤訊息,仍停在登入表單 |
| 4 | 登出 | 在帳號頁登出 | 回到登入表單 |
| 5 | 歌曲清單 | 回媒體庫 | 清單出現事先放進裝置的測試音檔,標題正確 |
| 6 | 播放 | 點測試音檔 | mini player 出現、顯示該曲目,播放位置會前進 |
| 7 | 播放控制 | 暫停 → 再播放 → 下一首 | 暫停時位置不動;下一首後曲目改變 |
| 8 | 播放頁 | 點 mini player 展開 | 播放頁顯示同一首曲目與進度條 |

實作細節:

- **測試音檔**:用 ffmpeg 產生兩個幾秒鐘的純音檔(不同標題的 metadata),放在
  `integration_test/assets/`,沒有版權問題。兩個檔案才測得到「下一首」。
- **找元件**:專案裡的 `Key` 很少。用 widget 型別與 l10n 文字找,沒有為了測試在 `lib/` 加 `Key`。
- **語言**:文字一律從畫面上的 `AppLocalizations` 取,不寫死,模擬器是哪種系統語言都能跑。
- **狀態**:播放位置、登入狀態直接讀 app 的 provider(`audioPlayerServiceProvider`、`authServiceProvider`)。
- **啟動方式**:直接呼叫 `lib/main.dart` 的 `main()`,不換任何 fake,測的是真的 app。
- 新增的 dev 相依:`integration_test`(Flutter SDK 內建)。

## 分階段

### 階段 0:`ci.yml` 的 `check` job

只加 analyze 與 unit / widget test。不需要 secret、不需要模擬器,做完就有 push / PR 的保護。

### 階段 1:寫整合測試,本機先跑通

- 加 `integration_test` 相依、測試音檔、`smoke_test.dart` 與 helper。
- 在本機的模擬器或實機跑通八個案例(由使用者自己執行)。
- 順便驗證 `on_audio_query`、`sqlite3` 在 x86_64 模擬器上載不載得起來。

### 階段 2:`integration-test.yml` 與 `ci.yml` 的 `integration` job

- 建立測試帳號、設定兩個 secret。
- push 到 `master` 時跑;先觀察幾次的時間與偶發失敗率。

### 階段 3:發版擋關

- `release.yml`、`patch.yml` 加上 `needs: integration`。
- 階段 2 的失敗率太高時先不做這一步,否則發版會被偶發失敗卡住。

## 進度(2026-12-15)

- 已完成(只做過 `flutter analyze` 與語法檢查,**還沒有實際跑過**):
  - `.github/workflows/ci.yml`、`.github/workflows/integration-test.yml`
  - `scripts/integration_test.sh`
  - `integration_test/smoke_test.dart`、`integration_test/helpers/pump_until.dart`、
    `integration_test/assets/` 的兩個測試音檔(ffmpeg 產生的 30 秒純音)
  - `pubspec.yaml` 加上 `integration_test`
- 還沒做:階段 3(`release.yml`、`patch.yml` 的 `needs: integration`),等整合測試穩定後再加。

## 需要使用者做的事

- 在 Firebase console 建立測試用的 email / 密碼帳號。
- 在 GitHub repo 設定 `SEEK_TEST_EMAIL`、`SEEK_TEST_PASSWORD` 兩個 secret。
- 確認 Firebase Authentication 沒有開 App Check enforcement。
- 把測試帳號加進 `scripts/user_stats.py` 的 `TEST_EMAILS`,統計時才會排除它。

## 風險與待確認

- 模擬器一輪實際要多久、偶發失敗率多高(要實際跑幾次才知道)。
- **裝置的 logcat 看不到 app 的 log 時,`flutter test` 會永遠停在啟動畫面**:Flutter 工具是從 logcat
  讀出 Dart VM service 的位址才連得上 app,讀不到就一直等、沒有逾時。2026-12-15 在 vivo V2511
  (Android 16)實機上遇到:app 的 VM service 已經在聽,但 logcat 裡沒有任何一行該 app 的 log。
  模擬器沒有這個限制;實機要先打開廠牌的 log 開關。
- 模擬器以 `-noaudio` 啟動,播放位置會不會照常前進。
- `on_audio_query`、`sqlite3` 在 x86_64 模擬器上載不載得起來。
  (`ffmpeg_kit_flutter_new` 已確認:4.3.2 用的 `ffmpeg-kit-full-gpl` 2.1.0 有 x86_64 的函式庫。)
- email 登入在 `google_apis` 模擬器映像上能不能正常運作。
- `adb install -g` 授予的權限在 `flutter test` 重新安裝後會不會保留。
- 登入同步會不會把測試資料推到測試帳號的雲端,以及要不要每次清理。
- 連的是正式 Firebase 專案:網路或 Firebase 出狀況時,登入案例會失敗並擋住發版。
  之後若太常發生,退路是改用 Firebase Auth Emulator(要在程式裡加切換入口)。
- 模擬器測不到廠牌系統的行為(vivo 背景切線等),這類問題仍照 plan 48 用手動驗證。

## 不在這次範圍

- 雲端真機(Developer Device Platform、BrowserStack、AWS Device Farm)。
- Google、Facebook、手機號碼登入的自動化。
- AI 歌詞、自動對時、同步、備份的整合測試。
- 播放清單、書籤、統計、工具頁的整合測試;Isar → drift 匯入的整合測試。
- iOS。
