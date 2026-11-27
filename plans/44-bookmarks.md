# 44 — 書籤(Bookmark)

## 目標
播放時把「這首歌的這個時間點」存成書籤,之後從工具頁「產出 › 書籤」
一點就從該位置接著播。

命名用「書籤 / Bookmark」:Podcast、有聲書 App 記錄時間點的通用說法,
使用者不需解釋即可理解。

## 使用流程
1. 播放頁次控制列**「更多」選單**裡的「加入書籤」項目(曲目在音樂庫時顯示,排在「加入播放清單」之後);
   歌詞滿版模式的 AppBar 選單(`LyricsModeMenu`)也有同一個項目,排在快進退秒數之後。
   點選取**按下當下**的播放位置(對話框開著時歌還在走),開啟書籤對話框:
   - 標題「加入書籤」,內容只有要加入的時間點與選填的註記(書籤名稱,上限 50 字)。
   - 按「加入書籤」寫入並 toast「已加入書籤 1:23」;「取消」直接關閉。
   - 不列出這首歌的既有書籤;檢視走下一項,刪除在書籤頁。
   「加入書籤」下方是**「這首歌的書籤」**(兩個選單都有,顯示條件相同),開啟對話框:
   - 依時間點由前到後列出這首歌的書籤(時間點 + 註記);沒有時顯示「這首歌還沒有書籤」。
   - 點一筆:seek 到該時間點並關閉對話框(對話框開著時已換歌就不 seek)。
   - 下方「更多書籤」:關閉對話框與播放頁,前往書籤頁(`go('/tools/output/bookmarks')`)。
2. 工具頁「產出」區多一張 **書籤** 卡片,caption 顯示書籤數。
3. 書籤頁 `/tools/output/bookmarks`:新到舊條列,每列是曲目 + 右側時間點,有註記時顯示在時間下方。
   - 點:以書籤頁中的曲目(去重、依列表順序)為佇列,從書籤位置開始播並開播放頁;
     已是目前曲目則只 seek。
   - 長按:操作表單 → 刪除書籤。
   - 曲目已不在音樂庫的書籤略過不顯示(同其他產出集合)。

## 資料
- `BookmarkEntity`(Isar):`trackId`(hash index)、`positionMs`、`title`(加入當下曲名)、
  `note`(註記,可為 null)、`createdAt`。一首可有多筆。
- `BookmarkRepository`:`watchAll()`、`add()`、`delete()`;寫入一律 `writeTxnSync`
  (理由同 PlaylistRepository)。
- v1 只存本機,不進 Google Drive 備份(之後要做再加 `bookmarks_backup.dart`)。

## 實作
- `lib/features/bookmarks/`
  - `models/bookmark_entity.dart`(+ `.g.dart`,build_runner 產生)
  - `services/bookmark_repository.dart`(含 `bookmarkRepositoryProvider`,沿用 repository 慣例)
  - `providers/bookmark_entities_provider.dart`:stream。
  - `providers/output_bookmark_items_provider.dart`:對回音樂庫,新到舊。
  - `providers/track_bookmarks_provider.dart`:family(trackId),單曲書籤依時間點排序。
  - `models/bookmark_item.dart`:entity + track。
  - `services/open_bookmark.dart`:播放 + seek + 開播放頁。
  - `output_bookmarks_page.dart`、`widgets/bookmark_actions_sheet.dart`
- `openIsar()` 加入 `BookmarkEntitySchema`。
- `PlaybackController.playTracksAt` / `AudioPlayerService.setPlaylist` 加可選
  `initialPosition`,直接從書籤位置載入,不會先從 0 秒播一下再跳。
- `OutputCollection` 加 `bookmarks`;caption 由集合自己決定(書籤顯示「N 個書籤」)。
- 路由:`/tools/output/bookmarks`,排在 `:tool` 之前。
- `widgets/bookmark_dialog.dart`;書籤入口放在次控制列「更多」選單(`_PlayerMenuAction.bookmark`)
  與歌詞滿版選單(`_LyricsModeAction.bookmark`)。
- `widgets/track_bookmarks_dialog.dart`;入口為兩個選單的 `trackBookmarks` 項目。
- GA:`PlayerAction.bookmarkAdd` / `bookmarkSeek` / `bookmarkMore`;
  播放用 `PlaylistAction.playTrack`、刪除用 `PlaylistAction.removeTrack`,
  source 新增 `outputBookmarks`。
- l10n(17 語言):`output_bookmarks`、`output_bookmarks_empty`、`bookmark_add`、
  `bookmark_added`、`bookmark_delete`、`bookmark_count`、`bookmark_note`、
  `bookmark_track_list`、`bookmark_track_empty`、`bookmark_more`。

## 驗證
- `dart run build_runner build`、`flutter gen-l10n`、`flutter analyze`。
- 實機:播放中從「更多」選單點書籤 → 對話框時間正確、可填註記、加入後 toast;工具頁書籤卡片數字更新;
  書籤頁顯示註記、點選從該位置播放、播放頁開啟;同曲點另一個書籤只 seek;長按刪除。
