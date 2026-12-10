# 45 — 媒體庫三個區塊共用 Scaffold

## 背景

「媒體庫」的本地音樂 / 播放清單 / 資料夾三個區塊原本各自帶一個 `Scaffold`
(頂欄 + tag 列 + 清單),整頁放進 `TabBarView` 左右滑動,再用 `LibrarySwipePin`
以反向位移讓三份頂欄與 tag 列看起來固定不動。

三個區塊在根頁的頂欄完全相同(`AppLogoLeading` + `AppNameTitle`、沒有 actions),
tag 列也相同,只有排序按鈕開的面板與下方清單不同,沒有必要各畫一份。

## 作法

- `LibraryPage` 自己建唯一的 `Scaffold`:
  - `appBar`:`LibraryCollapsingAppBar` 包共用的 `AppBar`。
  - `body`:`LibrarySectionTabs`(tag 列 + 排序按鈕)在上,`TabBarView` 在下。
  - 排序按鈕依目前區塊呼叫 `editLibrarySectionSort`。
- 三個區塊在 `TabBarView` 裡只回傳清單內容:
  - `PlaylistsPage`、`FoldersPage`:移除 `Scaffold`、`headerBuilder`、`appBarBuilder`
    與各自的 `_editSort`。
  - 本地音樂:清單與掃描狀態抽成 `LocalMusicTrackList`
    (`lib/features/playlists/widgets/local_music_track_list.dart`)。
    `LocalMusicPlaylistPage` 只剩「單一資料夾頁」的外殼(`Scaffold` + 頂欄),
    `folderPath` 改為必填。
- 排序面板的開啟邏輯集中到 `lib/features/library/library_section_sort.dart`。
- 刪除 `LibrarySwipePin`。

## 不變的行為

- 左右滑動切換區塊、tag 底色跟著滑、頂欄隨清單捲動收合。
- 跨過中間區塊時直接跳頁(`LibrarySectionTabController` 保留)。
- 各區塊以 `LibrarySectionKeepAlive` 保留捲動位置。
- 排序的記錄方式與 analytics 事件。

## 範圍外

- 各區塊在 `build()` 內做的分組 / 排序移到 provider。
- 預先建立尚未顯示的區塊。
