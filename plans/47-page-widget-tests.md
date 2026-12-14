# 47 — 依頁面拆分的畫面測試(mock repo → 驗證顯示)

## 目標

用假的 repository / 音樂庫回傳固定資料,驗證每個頁面「該顯示什麼、操作後變成什麼」。
一個頁面一個 test file;案例太多的頁面再依「顯示 / 排序 / 操作」拆檔。

現有測試(`test/core`、`test/features/*`)測的是 repository、parser、備份等邏輯層,
這份計畫補的是**畫面層**,兩者不重疊:repository 寫進 drift 對不對,仍由
`track_repository_test.dart` 這類測試負責。

## 測試形式

- 用 `testWidgets`(widget test)。雖然口頭叫 unit test,但要驗證畫面就得 pump widget。
- 純邏輯(排序、分組)另外用 `test` 寫 provider / model 測試,不必起畫面,
  案例可以列得很細;畫面測試只挑代表性的幾種排序確認「有接上」。

## Mock 策略

Repository 都是直接包 drift 的 concrete class,沒有介面。採**手寫的有狀態 Fake**,
不加 mocktail、畫面測試也不開資料庫:

| 要換掉的 | 換成 | 原因 |
| --- | --- | --- |
| `playlistRepositoryProvider` | `FakePlaylistRepository implements PlaylistRepository`:記憶體 list + `StreamController`,`create / rename / delete / addTrack / removeTrack / setSort / markPlayed …` 改 list 後重新 emit | 改名、刪除後畫面要跟著變,stub 回傳值做不到;有狀態的 fake 可以同時驗證「畫面」與「repo 最後的內容」 |
| `bookmarkRepositoryProvider`、`lyricsRepositoryProvider`、`trackCoverRepositoryProvider` | 同樣的有狀態 fake(只實作頁面用到的方法,其餘 `noSuchMethod` 丟錯) | 同上 |
| `musicLibraryProvider` | `FakeMusicLibrary`(`build()` 回傳指定曲目,`refresh()` 記呼叫次數) | 不碰 MediaStore;`widget_test.dart` 已有同樣做法 |
| `trackFileStatsProvider` | 固定的 `filePath → TrackFileStat` | 原本做 `File.stat()`,widget test 的 fake async 下真實 I/O 不會完成;「加入時間」排序也要靠它 |
| `trackPlayStatsProvider` | 固定的 `trackId → TrackPlayStat` | 原本讀統計(資料庫);「最近播放 / 播放次數」排序要靠它 |
| `statisticsControllerProvider` | 回傳指定 `StatisticsData` 的 fake notifier | 統計頁用 |
| `playbackControllerProvider` | `FakePlaybackController`:記下 `playTracksAt(tracks, index)` / `playTrack` 的參數 | 驗證「點了第幾首、佇列是什麼」,不啟動播放器 |
| `audioPlayerServiceProvider`、`currentTrackIdProvider`、`currentMediaItemProvider` | fake / 固定值 | 控制「目前播放中的曲目」以驗證高亮;null 時 mini player 不顯示 |
| `trackArtworkProvider`(family) | 一律回 null | 不走內嵌封面的 plugin,縮圖顯示佔位圖 |
| `trackEntityMigrationProvider` | 已完成 | 不蓋 loading |
| `preferencesServiceProvider` | `SharedPreferences.setMockInitialValues` | 用初始值指定「一開始在哪個區塊、記住的排序」 |

不用 in-memory drift 的理由:drift 的 stream 在 `testWidgets` 的 fake async 下要額外處理
(關閉時殘留 timer),fake 比較單純、也比較快。**若希望改名 / 刪除走真的 repository + 記憶體資料庫
(`test/helpers/test_database.dart`),只要把 fake 換成 override `appDatabaseProvider`,測試案例不變。**

### 已知的坑(寫 helper 時一次處理)

- **權限**:`permissionService` 是全域 const,換不掉。歌曲區塊在音樂庫為空時會自動
  `ensureAudioPermission` → 呼叫 permission_handler 的 method channel。
  空狀態的測試要用 `TestDefaultBinaryMessengerBinding` mock 這個 channel(回 denied),否則會丟
  `MissingPluginException`。
- **Toast**:`showAppToast` 掛在 `rootNavigatorKey` 的 overlay,所以測試的 app 外殼一定要用
  `rootNavigatorKey`;toast 會停留約 3 秒,測試結束前要 `pump(const Duration(seconds: 4))`,
  否則報 timer 還沒結束。
- **無限動畫**:播放中那一列的跳動指示器、跑馬燈會讓 `pumpAndSettle` 逾時;有「播放中」的
  案例改用 `pump(duration)`。
- **Analytics**:Firebase 沒初始化時 `logAnalyticsAction` 直接略過,不用處理。
- **字串**:預設語系是 en。斷言用 `lookupL10n(const Locale('en')).xxx` 取字串,不寫死英文,
  改文案時測試不會壞。
- **找元件**:優先用文字與 widget 型別(`find.byType(LibrarySortButton)`、
  `find.byType(NewPlaylistCard)`);只有圖示、沒有文字又會重複的才加 `Key`。

## 共用檔案(`test/helpers/`)

| 檔案 | 內容 |
| --- | --- |
| `fixtures.dart` | `track(id, title:, artist:, folder:, durationMs:)`、`playlist(id, name:, trackIds:, createdAt:, lastPlayedAt:)`、`favorites()`、`recentlyPlayed(entries)`、`bookmark(...)` 等建資料的小函式,以及一組固定曲庫(3 個資料夾、約 6 首,標題 / 時長 / 加入時間 / 播放次數各不相同,排序結果才分得出來) |
| `fake_music_library.dart` | `FakeMusicLibrary` |
| `fake_playlist_repository.dart` | `FakePlaylistRepository` |
| `fake_bookmark_repository.dart` / `fake_lyrics_repository.dart` / `fake_track_cover_repository.dart` | 各自的 fake |
| `fake_playback_controller.dart` | `FakePlaybackController` |
| `fake_statistics_controller.dart` | 回傳指定 `StatisticsData` |
| `mock_permission_channel.dart` | `mockAudioPermission(granted:)` |
| `test_app.dart` | `TestAppData`(曲庫、播放清單、stats、目前播放曲目、prefs 初始值 …)與 `pumpApp(tester, data, {location})`:組好上表所有 override,用真的 `routerProvider` + l10n + theme 起一個 `MaterialApp.router`,再 `router.go(location)`;回傳 handle,可取 `router`、各 fake、`l10n` |

用真的 router 而不是把單一頁面包進 `MaterialApp`:頁面之間用 `context.push` 跳轉,
這樣「點清單 → 進詳細頁」可以直接看到下一頁,也能斷言 `router` 目前的 location。
不用 `SeekPlayerApp` 本體,免得連同步、背景歌詞任務等服務一起啟動。

## 測試檔案與案例

檔案放在 `test/features/<feature>/`,比照現有結構。標 ★ 的是第一批。

### 媒體庫外框

**`library/library_page_test.dart`**
- 顯示三個區塊 tag(歌曲 / 播放清單 / 資料夾),預設區塊的內容可見
- 點 tag 切換區塊,內容跟著換
- prefs 記的是「播放清單」時,開啟直接停在播放清單
- 排序按鈕依目前區塊開對應的排序面板(歌曲 → 曲目排序;播放清單 / 資料夾 → 各自的標題)

### 歌曲(songs)

**★ `library/songs_section_test.dart` — 顯示與點擊**
- 曲庫有資料:每首顯示標題與歌手;沒有歌手的只顯示標題
- 預設排序(加入時間新到舊)的顯示順序
- 曲庫為空:顯示 `music_empty` 與重新掃描按鈕;點按鈕 → `FakeMusicLibrary.refresh` 被呼叫一次(權限 mock 為 granted)
- 載入中(`build()` 尚未完成):顯示 loading,不顯示空狀態
- 點第 N 首 → `playTracksAt` 收到「畫面上的順序」的清單與 index N
- 目前播放曲目的那一列以主題色顯示標題、其他列沒有
- 從別的區塊切回歌曲 → `refreshIfGranted` 被呼叫

**★ `library/songs_section_sort_test.dart` — 排序**
- 點排序按鈕:面板列出加入時間 / 最近播放 / 播放次數 / 名稱 / 時長,沒有「清單順序」;目前選中的有標示
- 選「名稱」→ 清單變成 A→Z;再選一次方向 → Z→A
- 選「時長」「播放次數」「最近播放」各一個案例,確認順序
- 選完後寫進 prefs(`library.sort.all`);prefs 已有紀錄時,開啟就照紀錄排
- 沒播過的曲目排在最後(最近播放 / 播放次數)

**★ `music_list/track_actions_sheet_test.dart` — 長按**
- 長按曲目:表單顯示封面 + 曲名,以及「加入我的最愛」「加入播放清單」「曲目資訊」三列
- 曲目已在我的最愛:第一列改成「從我的最愛移除」
- 點「加入我的最愛」→ 表單關閉、fake repo 的我的最愛包含該曲、toast 顯示 `playlist_added`
- 點「曲目資訊」→ 對話框顯示歌手 / 時長 / 檔案位置;沒有歌手 / 時長時顯示「未知」
- 點「加入播放清單」→ 換成加入播放清單表單(細節見下一個檔案)

**★ `playlists/add_to_playlist_sheet_test.dart` — 把一首歌加到 playlist**
- 列出「新增播放清單」+ 我的最愛 + 使用者清單;不列最近播放 / 有歌詞 / 書籤
- 點某個清單 → repo 該清單的 `trackIds` 多了這首、表單關閉、toast `playlist_added(清單名)`
- 已包含這首的清單:列尾有打勾;再點一次 → 從清單移除、toast `playlist_removed`
- 點「新增播放清單」→ 輸入名稱確認 → repo 多一個清單且已包含這首
- 命名對話框按取消 → 什麼都沒變

**`library/folders_section_test.dart`**
- 依曲目所在目錄分組,每張卡片顯示資料夾名稱、曲目數、前幾首曲名
- 預設依名稱 A→Z;換成加入時間 / 最近播放後順序改變
- 曲庫為空顯示空狀態;點卡片 → location 變成 `/library/folder?path=…`

**`playlists/folder_tracks_page_test.dart`**(`LocalMusicPlaylistPage`)
- 頂欄是資料夾名稱;只列這個資料夾的曲目
- 排序各資料夾各記各的(prefs key 帶資料夾路徑),不影響「全部歌曲」
- 點曲目 → `playTracksAt` 的佇列只有這個資料夾的曲目,且記下資料夾的最近播放
- 資料夾沒有曲目時不顯示排序按鈕

### 播放清單(playlist)

**★ `playlists/playlists_section_test.dart` — 列表顯示**
- 第一列固定是「新增播放清單」卡片
- 預設順序:使用者清單(建立時間新到舊)在前,系統清單(我的最愛、最近播放、有歌詞、書籤)在後
- 卡片顯示名稱、項目數、前幾首曲名;系統清單顯示在地化名稱
- 空的清單顯示「0 首」說明;書籤清單沒有書籤時不顯示該說明
- 清單裡有曲庫已不存在的 trackId:項目數 / 預覽不把它算進去(依 `playlistPreviewProvider` 現況斷言)
- 點卡片 → location 變成 `/library/playlists/:id`

**★ `playlists/playlists_section_actions_test.dart` — 新增 / 改名 / 刪除**
- 新增:點卡片 → 命名對話框;名稱留空時確認鈕停用;輸入後確認 → repo 多一個清單,並進到該清單的「增加項目」頁(location 帶 `addTracks=1`)
- 長按使用者清單 → 表單標題是清單名稱,有「重新命名」「刪除」
- 長按系統清單(我的最愛等)→ 不出現表單(卡片不接長按,放開等同點擊)
- 重新命名:對話框預填舊名稱 → 改名確認 → 卡片顯示新名稱、repo 已更新;取消 → 不變
- 刪除:確認對話框 → 確認後卡片消失、repo 少一個;取消 → 還在

**`playlists/playlists_section_sort_test.dart`**
- 排序面板列出建立時間 / 最近播放 / 名稱
- 依名稱:系統清單和使用者清單混在一起排
- 依最近播放:播過的在前,沒播過的維持預設順序
- 依建立時間舊到新:系統清單仍固定在後
- 這些排列組合的細節放在 `sorted_playlists_provider_test.dart`(純 provider 測試),畫面只留上面幾個

**★ `playlists/playlist_detail_page_test.dart` — 使用者清單**
- 頂欄顯示清單名稱;曲目依清單順序顯示
- 空清單:只顯示「新增歌曲」列(`playlist_empty` 只在不可增加項目的清單出現)
- 有曲目時最後一列是「新增歌曲」
- 點曲目 → `playTracksAt(清單曲目, index)`,且 repo 的 `lastPlayedAt` 被更新
- 長按曲目 → 表單有我的最愛 / 從清單移除 / 加入播放清單 / 曲目資訊;點「從清單移除」→ 該列消失
- 更多選單:新增歌曲 / 編輯 / 刪除播放清單;刪除確認後回到上一頁且 repo 已刪除
- 排序:面板多一個「清單順序」;選名稱後順序改變、repo 的 `sortField` 被寫入;重新進頁仍照紀錄排

**`playlists/playlist_detail_system_test.dart` — 系統清單**
- 我的最愛:長按表單沒有「加入 / 移出我的最愛」那一列(已有「從清單移除」)
- 最近播放:依今天 / 昨天 / 日期分組;沒有排序按鈕、沒有「新增歌曲」;長按表單沒有「從清單移除」;更多選單只有「清空」,確認後清單變空
- 有歌詞:列出 fake lyrics repo 中有內容的曲目;不可新增項目
- 書籤(`bookmarks/output_bookmarks_page_test.dart`,獨立一檔):新到舊列出,右側顯示時間點與註記;空狀態;長按 → 刪除後該列消失

**`playlists/playlist_add_tracks_page_test.dart` — 增加項目**
- 只列出尚未加入的曲目;全部都加入過顯示 `playlist_all_added`;曲庫為空顯示 `music_empty`
- 勾選後底部按鈕顯示數量(`playlist_add_tracks_count`);全選 / 取消全選
- 按確認 → repo 一次加入勾選的曲目(依勾選順序)並離開;直接返回 → repo 不變
- 搜尋 / 資料夾篩選後只剩符合的;沒結果顯示 `playlist_search_no_result`

**`playlists/playlist_edit_tracks_page_test.dart` — 編輯播放清單**
- 只列已加入的曲目;標記移除後該列消失,按儲存才寫回 repo
- 拖曳排序後儲存 → repo 的 `trackIds` 是新順序;直接返回 → 不變

**`playlists/playlist_search_page_test.dart` — 清單 / 資料夾內搜尋**
- 沒輸入時顯示提示;輸入後列出標題或歌手符合的曲目,命中片段有標示
- 沒結果顯示 `playlist_search_no_result`
- 範圍正確:清單內搜尋只找該清單;帶 `folder` 只找該資料夾
- 點結果 → `playTrack`;「播放全部」→ `playTracksAt(結果, 0)`

**`playlists/search_tab_test.dart` — 「搜尋」分頁**
- 沒輸入:有搜尋紀錄時列出紀錄,沒有則顯示提示;點紀錄填回搜尋欄;清除紀錄
- 輸入後分「歌曲」「播放清單」兩段,播放清單段列出名稱符合的清單,點了進詳細頁
- 最上面有「線上找歌詞」那一列(只驗證顯示,線上結果需要 fake `lrclibClientProvider`,放最後一批)

### 工具

**`tools/tools_page_test.dart`**:列出各工具的名稱與說明、最後是「任務」列;點工具 → `/tools/<name>`

**`tools/tool_track_picker_page_test.dart`**:列出曲庫;搜尋 / 資料夾 / 排序;空曲庫與搜尋無結果的訊息;
點曲目**不播放**(`playTracksAt` 沒被呼叫)且 location 換成編輯頁;「編輯歌詞」工具多一個開檔按鈕

**`output/output_tasks_page_test.dart`**:沒有任務顯示空狀態;有進行中的任務時顯示「產生 / 對時」標籤

### 個人

**`profile/profile_page_test.dart`**:各入口列顯示,點了進對應頁

**`profile/settings_page_test.dart`**:顯示目前的語言 / 主題 / 顏色;切換主題、漸層開關、播放頁預設分頁後
`settingsControllerProvider` 的 state 與 prefs 跟著變

**`profile/language_page_test.dart`**:列出語言,選了之後畫面文字換語系

**`profile/statistics_page_test.dart`**:沒有資料顯示 `statistics_empty`;有資料顯示總時間、播放次數、排行前幾名;
重設 → 確認對話框 → 清空(未登入的文案;已登入的文案另一個案例)

**`profile/about_page_test.dart`**:顯示版本號(override `appVersionProvider`)

帳號頁(登入流程)依賴 Firebase Auth,先不做。

### 播放器(最後一批)

**`mini_player/mini_player_test.dart`**:沒有目前曲目時不顯示;有的話顯示曲名與播放 / 暫停鈕

播放頁、歌詞檢視 / 編輯、歌詞 / 封面編輯工具頁牽涉 `AudioPlayerService` 的多個 stream 與背景任務,
需要較完整的 fake,等前面幾批穩定後再另開計畫。

## 實作進度

- **helpers 與第一批(★)已寫完**(尚未執行,由使用者跑)。
- 第一批還用不到書籤 / 歌詞 / 封面的 repository,先直接 override
  `bookmarkEntitiesProvider`、`lyricsEntitiesProvider`、`trackArtworkProvider`;
  對應的 fake repository 等寫到書籤頁、有歌詞清單時再補。
- `FakeAudioPlayerService` 取代真的播放器服務(不建立 just_audio 的播放器)。
- **第二批已寫完**(尚未執行,由使用者跑):`library_page_test`、`folders_section_test`、
  `folder_tracks_page_test`、`playlists_section_sort_test`、`playlist_detail_system_test`、
  `bookmarks/output_bookmarks_page_test`、`playlist_add_tracks_page_test`、
  `playlist_edit_tracks_page_test`、`playlist_search_page_test`、`search_tab_test`。
  - 書籤改用 `FakeBookmarkRepository`(override `bookmarkRepositoryProvider`),刪除後畫面會跟著更新;
    歌詞仍直接 override `lyricsEntitiesProvider`。
  - 播放清單排序直接在畫面測(選項少),沒有另寫 `sorted_playlists_provider_test`。
  - 編輯頁的調整順序是直接呼叫 `PlaylistEditTracksList.onReorder`,不模擬拖曳手勢。
  - 留到之後:點書籤播放(`openBookmark` 會開播放頁,併入播放器那批)、
    搜尋分頁的線上歌詞結果(需要假的 LRCLIB client)。

- **第三批已寫完**(尚未執行,由使用者跑):`tools/tools_page_test`、
  `tools/tool_track_picker_page_test`、`output/output_tasks_page_test`、`profile/profile_page_test`、
  `profile/settings_page_test`、`profile/language_page_test`、`profile/statistics_page_test`、
  `profile/about_page_test`。
  - 新增 fake:`FakeStatisticsController`(統計放記憶體)、`FakeSyncService`、
    `FakeAppDataResetService`、`FakeTrackFileMatcher`、`FakeUser`;另外 override
    `appVersionProvider`、`firebaseAvailableProvider`、`authStateProvider`、`trackCoverProvider`。
  - 測試外殼的語系改成跟著 `settingsControllerProvider` 的語言設定(沒選時用測試語系),
    語言頁才驗得到「畫面換語系」。
  - 選曲頁「點曲目進編輯頁」只用「更改封面」驗證;製作 / 編輯歌詞的編輯頁併入播放器那批。
  - 沒測:意見回饋與隱私權政策(開外部 app)、開放原始碼授權頁、任務頁點曲目(開播放頁)、
    「編輯歌詞」開歌詞檔。

- **第四批已寫完**(尚未執行,由使用者跑):`mini_player/mini_player_test`。
  - `FakeAudioPlayerService` 改成有狀態:播放 / 暫停會切換狀態並通知畫面,切歌只記次數,
    另外提供播放位置(`positionDataStream`、`player.positionStream`)。
  - 新增 `FakePlayerPageController`:點 mini player 本體只記「要求開啟播放頁」的次數,
    不真的開播放頁。
  - `TestAppData.nowPlaying` 讓 mini player 出現;`TestApp.setNowPlaying` 模擬換歌。
    原本的 `currentTrackId` 仍只標示清單裡播放中的那一列。
  - 四批都寫完了;播放頁、歌詞檢視 / 編輯與前面幾批跳過的項目另開計畫。

## 實作順序

1. **helpers**:`fixtures`、各 fake、`mock_permission_channel`、`test_app`。先用一個最小案例
   (歌曲區塊顯示曲目)確認外殼起得來,再往下寫。
2. **第一批(★)**:歌曲顯示 / 排序 / 長按、加入播放清單、播放清單列表 / 新增改名刪除、播放清單詳細頁。
3. **第二批**:媒體庫外框、資料夾、系統清單、增加 / 編輯項目、搜尋。
4. **第三批**:工具、個人。
5. **第四批**:mini player;播放頁另開計畫。

每批寫完跑 `flutter analyze`;測試由使用者自己跑。

## 可能需要動到的正式程式碼

原則上不改。預期只有兩種小改動,遇到再個別確認:
- 只有圖示、畫面上又重複出現而找不到的元件,補一個 `Key`。
- 若某個頁面直接用了換不掉的全域物件(目前已知只有 `permissionService`,用 channel mock 繞過),
  再評估是否改成 provider。
