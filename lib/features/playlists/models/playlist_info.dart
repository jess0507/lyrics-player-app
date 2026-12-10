/// 播放清單的基本資訊(名稱與類型),不含曲目、最近播放時間等常變動的欄位。
/// record 以值比較,畫面只在這些欄位真的改變時重建。
typedef PlaylistInfo = ({
  String name,
  bool isFavorites,
  bool isRecentlyPlayed,
  bool isWithLyrics,
  bool isBookmarks,
});
