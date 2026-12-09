/// 曲目搜尋的範圍,也是搜尋字串 / 結果 provider 的 key:
/// 各搜尋頁(底部導覽的搜尋分頁、資料夾內搜尋、單一清單內搜尋)各自一份狀態,
/// 不會互相帶到對方輸入的關鍵字。
///
/// [playlistId] 為 null 代表「本地音樂」虛擬清單(整個音樂庫);
/// 再帶 [folderPath] 時只搜尋該資料夾。
typedef PlaylistSearchScope = ({int? playlistId, String? folderPath});
