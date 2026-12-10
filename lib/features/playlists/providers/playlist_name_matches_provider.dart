import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_name_match.dart';
import 'package:seek_player/features/playlists/models/playlist_search_scope.dart';
import 'package:seek_player/features/playlists/providers/playlist_preview_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_search_query_provider.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/shared/l10n_lookup.dart';

/// 搜尋頁中名稱符合關鍵字的播放清單(只比對名稱,不比對清單內的曲目);
/// 使用者清單在前、系統清單在後(與播放清單頁一致)。
///
/// 只有搜尋整個媒體庫(非單一清單 / 資料夾)時才列播放清單,其餘範圍或
/// 未輸入關鍵字時回空清單。參數帶畫面語系:系統清單的名稱是在地化字串,
/// 要用顯示的名稱比對。
final playlistNameMatchesProvider = Provider.autoDispose
    .family<
      List<PlaylistNameMatch>,
      ({PlaylistSearchScope scope, Locale locale})
    >((ref, arg) {
      final scope = arg.scope;
      if (scope.playlistId != null || scope.folderPath != null) {
        return const [];
      }
      final query = ref
          .watch(playlistSearchQueryProvider(scope))
          .trim()
          .toLowerCase();
      if (query.isEmpty) return const [];

      final l10n = lookupL10n(arg.locale);
      final all = ref.watch(playlistsProvider).valueOrNull ?? const [];
      final ordered = [
        ...all.where((p) => !p.isSystem),
        ...all.where((p) => p.isSystem),
      ];
      return [
        for (final playlist in ordered)
          if (playlistDisplayName(playlist, l10n) case final name
              when name.toLowerCase().contains(query))
            (
              playlist: playlist,
              name: name,
              count: ref.watch(
                playlistPreviewProvider(
                  playlist.id,
                ).select((preview) => preview.count),
              ),
            ),
      ];
    });
