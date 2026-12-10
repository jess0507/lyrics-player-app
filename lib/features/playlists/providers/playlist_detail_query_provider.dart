import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 播放清單詳細頁的頁內搜尋字(每個清單各自一份,離開頁面即重置)。
final playlistDetailQueryProvider = StateProvider.autoDispose
    .family<String, int>((ref, playlistId) => '');
