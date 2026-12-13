# 46 — 本地資料庫由 Isar 改為 drift(SQLite)

## 動機

- 原版 `isar` 已停止維護,目前靠社群分支 `isar_community` 撐著;自訂的原生引擎
  (libmdbx)在部分裝置開不起來(`MDBX_INCOMPATIBLE`),開不起來 app 就無法啟動。
- drift 底層是 SQLite,維護活躍、沒有自訂引擎被棄養的風險。

## 做法

### 資料庫

- `lib/core/storage/app_database.dart`:`AppDatabase` 與 `openAppDatabase()`。
  SQL 在 drift 的背景 isolate 執行;開啟時設 `journal_mode = WAL`、
  `busy_timeout = 5000`。
- `app_database_tables.dart`:8 張表。6 張對應既有 entity(`@UseRowClass`,
  讀出來就是 feature 下的 entity 類別),2 張 `Legacy*` 只留給
  `TrackEntityMigration`(sha1 → SHA-256)讀取。
- `app_database_converters.dart`:DateTime 存 epoch 微秒;播放清單的
  `trackIds` / `recentlyPlayed` 存 JSON 文字。
- `entity_companions.dart`:entity → companion(寫入用)。entity 維持純 Dart
  類別,不 import drift。
- entity 的 `id` 預設值由 `Isar.autoIncrement` 改為 `unsavedId`(同為 int64 最小值)。

### 與 Isar 的差異

| 項目 | Isar | drift |
|---|---|---|
| 讀寫 API | 多為同步(`findAllSync` / `writeTxnSync`) | 一律非同步 |
| 歌詞 trackId、統計 (day, trackId) | 非唯一,寫入端保證 | 唯一索引 + upsert |
| 跨 isolate 的 watch | 自動通知 | 各連線獨立,需手動 `markTablesUpdated` |
| 統計 | 每次讀寫都同步查 DB | 整份載入記憶體(state),寫入後回寫 DB |

- repository 的讀取全部改回傳 `Future`,呼叫端補 `await`;
  `DomainBackup.encode()`、各 `*Sync.hasLocalData()` /
  `markExistingPending()` 跟著變成非同步。
- `StatisticsController`:state 先是空的,載入完成才換成實際資料;
  寫入方法自己等載入,同步 / 備份讀取前先 `await ensureLoaded()`。
  月總量一併放進 `StatisticsData.months`,`chartSeriesProvider` 改由 state 導出。
- 歌詞背景服務的 isolate 自己開一條連線;任務結束時 main isolate 的
  `LyricsBackgroundRunner` 手動 `markTablesUpdated`。

### 舊資料匯入(`lib/core/storage/legacy_isar/`)

- `importLegacyIsarIfNeeded()`:main() 開好 drift 後呼叫一次,把 Isar 全部
  collection 寫進 drift(同一個交易,id 原樣沿用),完成後舊檔改名為
  `seek_player.isar.imported` 留作備份。
  - 舊檔開不起來:回報後標記為已處理,以空資料庫繼續(app 可用)。
  - 寫入 drift 失敗:交易回復、不標記,下次啟動再試。
- Isar 的 schema 類別與產生碼凍結在這個目錄(`*.isar.dart` 是 3.3.2 產生的
  `*.g.dart` 改名;`isar_community_generator` 已移除,它鎖舊版 analyzer,
  與 `drift_dev` 衝突)。`isar_community` 固定在 3.3.2。

## 後續

- 等使用者都升級過含匯入的版本後:移除 `isar_community*` 相依、
  `legacy_isar/` 目錄、`.imported` 備份檔的清理、以及 `Legacy*` 兩張表
  (要調 `schemaVersion` 並補 migration)。
- 之後改欄位 / 加表都要調高 `AppDatabase.schemaVersion` 並寫 migration
  (建議屆時導入 `drift_dev schema dump` 做 migration 測試)。

## 驗證

- [ ] 全新安裝:建立清單 / 匯入歌詞 / 加書籤 / 播放累計統計,重開 app 資料都在。
- [ ] 由上一版(Isar)升級:曲目、歌詞、播放清單(含順序、最近播放)、書籤、
      統計(明細與月總量)、自訂封面都完整帶過來;`seek_player.isar` 變成
      `.imported`。
- [ ] 由 plans/38 之前的版本跳版升級:匯入後 `TrackEntityMigration` 照常執行。
- [ ] AI 產生 / 對時歌詞(背景服務):完成後歌詞清單與播放頁即時更新;
      滑掉 app 後任務仍能寫入結果。
- [ ] 雲端同步 / Drive 備份:上傳、還原、合併;重置統計後上傳的是歸零快照。
- [ ] 「更多 → 重置」的手動清除路徑。
- [ ] release build(含 Shorebird)能正常打包 sqlite3 原生庫,16 KB 分頁裝置可啟動。
