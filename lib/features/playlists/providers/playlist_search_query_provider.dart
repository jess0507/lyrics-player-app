import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/playlists/models/playlist_search_scope.dart';

/// 搜尋頁的搜尋字串,依搜尋範圍各自一份(離開頁面即重置)。
/// 底部導覽的搜尋分頁會一直留著,分開存才不會把關鍵字帶進其他搜尋頁。
final playlistSearchQueryProvider = StateProvider.autoDispose
    .family<String, PlaylistSearchScope>((ref, scope) => '');
