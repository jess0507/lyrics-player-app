#!/usr/bin/env bash
#
# integration_test.sh
# 在「已經開機並連上 adb」的 Android 模擬器或實機上跑整合測試
# (integration_test/smoke_test.dart)。CI 的 integration-test.yml 與本機都用這支。
# 做法與前置條件見 plans/49-ci-github-runner-integration-tests.md。
#
# 用法(從專案根目錄執行):
#   TEST_EMAIL=... TEST_PASSWORD=... ./scripts/integration_test.sh
#
# 本機不想每次打帳密,可以把它們放進 integration_test/test_account.local.json
# (格式照 test_account.example.json;已列入 .gitignore,不會進版控),之後直接跑:
#   FLUTTER="fvm flutter" ./scripts/integration_test.sh
# 有設 TEST_EMAIL / TEST_PASSWORD 環境變數時以環境變數為準(CI 用 repo secret)。
#
# 可選的環境變數:
#   FLUTTER     Flutter 指令,預設 flutter;本機用 fvm 時設成 "fvm flutter"
#   DEVICE_ID   adb 的裝置序號;只接一台裝置時不用給
#   ATTEMPTS      測試最多跑幾次(偶發失敗時重試),預設 2
#   TEST_TIMEOUT  單次測試(含建置、安裝)最多跑幾秒,預設 900;超過就中止並算失敗
#   START_TIMEOUT app 開起來後最多等幾秒讓測試開始,預設 120;超過視為卡在啟動畫面
#
# 流程:
#   1. 把 integration_test/assets/ 的測試音檔放進 /sdcard/Music 並觸發媒體掃描,
#      確認 MediaStore 查得到才往下。
#   2. 每次執行測試前安裝 debug APK 並一併授予執行期權限(讀取音訊、通知):
#      系統的權限對話框不是 Flutter 畫面,測試點不到,所以先給。
#      `flutter test` 結束時會把 app 移除(權限跟著消失),所以重試前要重裝。
#   3. 跑測試;測試期間每隔幾秒截一張圖(只留最後幾張),失敗時連同測試輸出與
#      logcat 留在 build/integration-test/。測試結束後 app 已被移除,事後才截圖只會拍到桌面。
#      `flutter test` 偶爾會等不到 app 回報的 VM service 位址而卡在啟動畫面,
#      所以加上逾時,卡住就中止、重試。
#
# 測試帳號必須先在 Firebase console 建好:app 的 email 登入在帳號不存在時會直接註冊。

set -euo pipefail

# 測試帳密:環境變數優先,否則用本機的帳密檔(不進版控)。
ACCOUNT_FILE="integration_test/test_account.local.json"
if [[ -n "${TEST_EMAIL:-}" && -n "${TEST_PASSWORD:-}" ]]; then
  ACCOUNT_ARGS=(
    --dart-define=TEST_EMAIL="$TEST_EMAIL"
    --dart-define=TEST_PASSWORD="$TEST_PASSWORD"
  )
elif [[ -f "$ACCOUNT_FILE" ]]; then
  # 自己讀出來再用 --dart-define 帶入(與環境變數走同一條路),缺欄位時直接講清楚。
  TEST_EMAIL="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1])).get("TEST_EMAIL", ""))' "$ACCOUNT_FILE")"
  TEST_PASSWORD="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1])).get("TEST_PASSWORD", ""))' "$ACCOUNT_FILE")"
  if [[ -z "$TEST_EMAIL" || -z "$TEST_PASSWORD" ]]; then
    echo "✗ $ACCOUNT_FILE 裡沒有 TEST_EMAIL 或 TEST_PASSWORD" >&2
    exit 1
  fi
  echo "▶ 使用 $ACCOUNT_FILE 的測試帳密"
  ACCOUNT_ARGS=(
    --dart-define=TEST_EMAIL="$TEST_EMAIL"
    --dart-define=TEST_PASSWORD="$TEST_PASSWORD"
  )
else
  echo "✗ 沒有測試帳密:請設定 TEST_EMAIL 與 TEST_PASSWORD,或建立 $ACCOUNT_FILE" >&2
  echo "  (格式照 integration_test/test_account.example.json)" >&2
  exit 1
fi

FLUTTER="${FLUTTER:-flutter}"
ATTEMPTS="${ATTEMPTS:-2}"
TEST_TIMEOUT="${TEST_TIMEOUT:-900}"
START_TIMEOUT="${START_TIMEOUT:-120}"
# 測試期間每隔幾秒截一張圖,每次執行只留最後幾張。
SHOT_INTERVAL=3
SHOT_KEEP=20
# debug build 的 applicationId 帶 .dev 後綴(見 android/app/build.gradle.kts)。
APP_ID="com.js.seek_player.dev"
APK="build/app/outputs/flutter-apk/app-debug.apk"
MUSIC_DIR="/sdcard/Music"
OUT_DIR="build/integration-test"

ADB=(adb)
DEVICE_ARGS=()
if [[ -n "${DEVICE_ID:-}" ]]; then
  ADB=(adb -s "$DEVICE_ID")
  DEVICE_ARGS=(-d "$DEVICE_ID")
fi

# 清掉上一輪的診斷資料,留下來的一定是這一輪的。
rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR"

if [[ ! -f "$APK" ]]; then
  echo "▶ 找不到 $APK,先建置 debug APK"
  $FLUTTER build apk --debug
fi

# --- 1. 測試音檔 -------------------------------------------------------------
echo "▶ 放入測試音檔並觸發媒體掃描"
"${ADB[@]}" shell mkdir -p "$MUSIC_DIR"
for file in integration_test/assets/*.mp3; do
  name="$(basename "$file")"
  "${ADB[@]}" push "$file" "$MUSIC_DIR/$name" >/dev/null
  # 新版 Android 用 MediaProvider 的 scan_file;舊版退回廣播。兩個都送,失敗不中斷。
  "${ADB[@]}" shell content call --uri content://media --method scan_file \
    --arg "$MUSIC_DIR/$name" >/dev/null 2>&1 || true
  "${ADB[@]}" shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE \
    -d "file://$MUSIC_DIR/$name" >/dev/null 2>&1 || true
done

found=0
for _ in $(seq 1 30); do
  found="$("${ADB[@]}" shell content query \
    --uri content://media/external/audio/media --projection title 2>/dev/null \
    | grep -c "Seek Test" || true)"
  [[ "$found" -ge 2 ]] && break
  sleep 2
done
if [[ "$found" -lt 2 ]]; then
  echo "✗ MediaStore 只查到 $found 個測試音檔(應為 2 個),媒體掃描沒有成功" >&2
  exit 1
fi
echo "✓ MediaStore 已有 $found 個測試音檔"

# --- 2、3. 安裝授權並跑測試 --------------------------------------------------
# 結束 [pid] 與它所有的子行程(`fvm flutter` 底下還有好幾層)。
kill_tree() {
  local pid="$1" child
  for child in $(pgrep -P "$pid" 2>/dev/null || true); do
    kill_tree "$child"
  done
  kill "$pid" 2>/dev/null || true
}

# 測試期間持續截圖到 [dir],只留最後 SHOT_KEEP 張。
capture_screens() {
  local dir="$1" i=0
  while true; do
    i=$((i + 1))
    "${ADB[@]}" exec-out screencap -p >"$dir/$(printf 'screen-%04d.png' "$i")" 2>/dev/null || true
    if [[ "$i" -gt "$SHOT_KEEP" ]]; then
      rm -f "$dir/$(printf 'screen-%04d.png' "$((i - SHOT_KEEP))")"
    fi
    sleep "$SHOT_INTERVAL"
  done
}

# 盯著 [test_pid] 這次測試,卡住就中止它:
# - app 已經開起來,卻過了 START_TIMEOUT 秒測試還沒開始(log 沒出現第一個步驟):
#   `flutter test` 沒連上 app,app 會一直停在啟動畫面;
# - 整體超過 TEST_TIMEOUT 秒。
watch_test() {
  local test_pid="$1" log="$2" elapsed=0 app_up=0
  while sleep 5; do
    elapsed=$((elapsed + 5))
    if [[ "$elapsed" -ge "$TEST_TIMEOUT" ]]; then
      echo "✗ 測試超過 $TEST_TIMEOUT 秒沒有結束,中止這次執行" >&2
      break
    fi
    grep -q '\[smoke\]' "$log" 2>/dev/null && continue
    if [[ -n "$("${ADB[@]}" shell pidof "$APP_ID" 2>/dev/null | tr -d '[:space:]')" ]]; then
      app_up=$((app_up + 5))
    fi
    if [[ "$app_up" -ge "$START_TIMEOUT" ]]; then
      echo "✗ app 開起來 $START_TIMEOUT 秒後測試仍未開始(flutter test 沒連上 app),中止這次執行" >&2
      break
    fi
  done
  kill_tree "$test_pid"
}

# 跑一次測試;通過回傳 0。卡住(見 watch_test)就中止並回傳失敗。
run_test() {
  local dir="$1" status=0
  local log="$dir/test.log"
  : >"$log"
  (
    set -o pipefail
    $FLUTTER test integration_test/smoke_test.dart ${DEVICE_ARGS[@]+"${DEVICE_ARGS[@]}"} \
      "${ACCOUNT_ARGS[@]}" 2>&1 | tee "$log"
  ) &
  local test_pid=$!

  capture_screens "$dir" &
  local shots_pid=$!
  watch_test "$test_pid" "$log" &
  local watchdog_pid=$!

  wait "$test_pid" || status=$?
  kill_tree "$watchdog_pid"
  kill_tree "$shots_pid"
  wait "$watchdog_pid" "$shots_pid" 2>/dev/null || true
  return "$status"
}

for attempt in $(seq 1 "$ATTEMPTS"); do
  attempt_dir="$OUT_DIR/attempt-$attempt"
  mkdir -p "$attempt_dir"

  echo "▶ 安裝 $APP_ID 並授予執行期權限(第 $attempt / $ATTEMPTS 次)"
  "${ADB[@]}" shell am force-stop "$APP_ID" >/dev/null 2>&1 || true
  "${ADB[@]}" install -r -g "$APK"

  echo "▶ 執行整合測試(第 $attempt / $ATTEMPTS 次)"
  "${ADB[@]}" logcat -c || true
  if run_test "$attempt_dir"; then
    echo "✓ 整合測試通過"
    rm -rf "$OUT_DIR"
    exit 0
  fi
  "${ADB[@]}" logcat -d >"$attempt_dir/logcat.txt" 2>/dev/null || true
  echo "✗ 第 $attempt 次失敗,測試輸出、logcat 與失敗前的截圖存到 $attempt_dir/"
done

echo "✗ 整合測試失敗(共試 $ATTEMPTS 次)" >&2
exit 1
