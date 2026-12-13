/// 還沒寫進資料庫的 entity 的 `id` 佔位值:寫入時不帶 id,由資料表的
/// AUTOINCREMENT 配號,寫入後再填回 entity。
///
/// 取 int64 最小值,不會與任何實際 id 相撞(播放清單的保留 id 是 -1、-2…)。
const int unsavedId = -0x8000000000000000;
