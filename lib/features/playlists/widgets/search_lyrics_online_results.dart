import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/lyrics/online/models/lrclib_result.dart';
import 'package:seek_player/features/lyrics/online/providers/lyrics_online_search_results_provider.dart';
import 'package:seek_player/features/player/widgets/lyrics_edit_page.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_hint.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_section_header.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 搜尋分頁的線上歌詞搜尋結果:依狀態顯示「搜尋中 / 失敗(可重試) /
/// 查無結果 / 候選列表」;點候選開啟歌詞頁檢視內容(唯讀)。
class SearchLyricsOnlineResults extends ConsumerWidget {
  const SearchLyricsOnlineResults({super.key, required this.keyword});

  final String keyword;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final provider = lyricsOnlineSearchResultsProvider(keyword);
    // 輔助文字顏色已調淡,字重用 w500 避免看起來單薄。
    final secondary = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.outline,
      fontWeight: FontWeight.w500,
    );

    return ref
        .watch(provider)
        .when(
          loading: () => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                Text(l10n.lyrics_search_online_searching, style: secondary),
              ],
            ),
          ),
          error: (_, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.lyrics_search_online_failed,
                    textAlign: TextAlign.center,
                    style: secondary,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.tonal(
                    onPressed: () => ref.invalidate(provider),
                    child: Text(l10n.common_retry),
                  ),
                ],
              ),
            ),
          ),
          data: (results) {
            if (results.isEmpty) {
              return PlaylistSearchHint(
                message: l10n.lyrics_search_online_no_result,
              );
            }
            // 第一列是區塊標題,其後才是各筆候選。
            return ListView.builder(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              itemCount: results.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return PlaylistSearchSectionHeader(
                    title: l10n.lyrics_search_online,
                  );
                }
                final result = results[index - 1];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  // 同步歌詞與純文字歌詞用不同圖示區分。
                  leading: Icon(
                    result.hasSyncedLyrics
                        ? Icons.sync_rounded
                        : Icons.subject_rounded,
                    color: scheme.outline,
                  ),
                  title: Text(
                    result.trackName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    _subtitle(result),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.outline,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  onTap: () => _openLyrics(context, result),
                );
              },
            );
          },
        );
  }

  /// 以唯讀的歌詞頁開啟候選內容:與套用歌詞時相同,優先用同步歌詞(LRC),
  /// 沒有才用純文字。掛在 root navigator,蓋過底部導覽列。
  void _openLyrics(BuildContext context, LrclibResult result) {
    Navigator.of(context, rootNavigator: true).push<void>(
      MaterialPageRoute(
        builder: (_) => LyricsEditPage(
          trackId: null,
          title: result.trackName,
          initialContent: result.hasSyncedLyrics
              ? result.syncedLyrics
              : result.plainLyrics,
          readOnly: true,
        ),
      ),
    );
  }

  /// 演出者 · 專輯 · 長度。
  String _subtitle(LrclibResult result) {
    final parts = [
      if (result.artistName.isNotEmpty) result.artistName,
      if (result.albumName case final album? when album.isNotEmpty) album,
      if (result.durationSeconds case final seconds?) _formatDuration(seconds),
    ];
    return parts.join(' · ');
  }

  String _formatDuration(double seconds) {
    final total = seconds.round();
    final minutes = total ~/ 60;
    final secs = total % 60;
    return '$minutes:${secs.toString().padLeft(2, '0')}';
  }
}
