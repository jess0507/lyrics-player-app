import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/output/output_tasks_page.dart';
import 'package:seek_player/features/library/library_page.dart';
import 'package:seek_player/features/playlists/local_music_playlist_page.dart';
import 'package:seek_player/features/playlists/playlist_detail_page.dart';
import 'package:seek_player/features/playlists/playlist_search_page.dart';
import 'package:seek_player/features/profile/about/about_page.dart';
import 'package:seek_player/features/profile/account/account_page.dart';
import 'package:seek_player/features/profile/profile_page.dart';
import 'package:seek_player/features/profile/settings/language_page.dart';
import 'package:seek_player/features/profile/settings/settings_page.dart';
import 'package:seek_player/features/profile/statistics/statistics_page.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/tools/cover_editor_page.dart';
import 'package:seek_player/features/tools/lyrics_edit_tool_page.dart';
import 'package:seek_player/features/tools/lyrics_editor_page.dart';
import 'package:seek_player/features/tools/models/tool_kind.dart';
import 'package:seek_player/features/tools/tool_track_picker_page.dart';
import 'package:seek_player/features/tools/tools_page.dart';
import 'package:seek_player/shared/widgets/back_to_library_scope.dart';
import 'package:seek_player/shared/widgets/scaffold_with_nav.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

/// 由右往左滑入的轉場頁(播放清單搜尋頁共用)。
CustomTransitionPage<void> _slideInPage({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage(
    key: key,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        SlideTransition(
          position: animation.drive(
            Tween(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeOutCubic)),
          ),
          child: child,
        ),
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/library',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ScaffoldWithNav(navigationShell: navigationShell),
        branches: [
          // StatefulShellBranch(
          //   routes: [
          //     GoRoute(
          //       path: '/music',
          //       builder: (context, state) => const MusicListPage(),
          //     ),
          //   ],
          // ),
          // 「工具」分頁:先選工具,再進選曲頁對單首曲目執行。
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/tools',
                builder: (context, state) =>
                    const BackToLibraryScope(child: ToolsPage()),
                routes: [
                  // 工具頁「任務」卡片的曲目清單。留在 shell 內,
                  // 保留底部導覽列;需排在 `:tool` 之前,以免被當成工具名稱。
                  GoRoute(
                    path: 'output/tasks',
                    builder: (context, state) => const OutputTasksPage(),
                  ),
                  // 選曲頁與編輯頁全螢幕顯示:掛在 root navigator,
                  // 蓋過 shell 的底部導覽列。
                  GoRoute(
                    path: ':tool',
                    parentNavigatorKey: rootNavigatorKey,
                    // 未知的工具名稱退回工具頁。
                    redirect: (context, state) =>
                        ToolKind.fromName(state.pathParameters['tool']) == null
                        ? '/tools'
                        : null,
                    builder: (context, state) => ToolTrackPickerPage(
                      tool: ToolKind.fromName(state.pathParameters['tool'])!,
                    ),
                    routes: [
                      // 選完曲目後依工具進對應的編輯頁(製作歌詞 / 編輯歌詞 / 封面)。
                      GoRoute(
                        path: ':trackId',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) {
                          final trackId = state.pathParameters['trackId']!;
                          final track = state.extra as Track?;
                          return switch (ToolKind.fromName(
                            state.pathParameters['tool'],
                          )!) {
                            ToolKind.lyrics => LyricsEditorPage(
                              trackId: trackId,
                              initialTrack: track,
                            ),
                            ToolKind.lyricsEdit => LyricsEditToolPage(
                              trackId: trackId,
                              initialTrack: track,
                            ),
                            ToolKind.cover => CoverEditorPage(
                              trackId: trackId,
                              initialTrack: track,
                            ),
                          };
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          // 「媒體庫」分頁:本地音樂與播放清單合併,頁內以 tag 切換。
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/library',
                builder: (context, state) => const LibraryPage(),
                routes: [
                  GoRoute(
                    path: 'search',
                    pageBuilder: (context, state) => _slideInPage(
                      key: state.pageKey,
                      // playlistId 為 null 代表「本地音樂」虛擬清單;
                      // 帶 folder 時只搜尋該資料夾。
                      child: PlaylistSearchPage(
                        playlistId: null,
                        folderPath: state
                            .uri
                            .queryParameters[PlaylistSearchPage.folderQuery],
                      ),
                    ),
                  ),
                  // 「媒體庫 › 資料夾」點進的單一資料夾曲目清單。
                  GoRoute(
                    path: 'folder',
                    builder: (context, state) => LocalMusicPlaylistPage(
                      folderPath: state.uri.queryParameters['path'] ?? '',
                    ),
                  ),
                  GoRoute(
                    path: 'playlists/:id',
                    builder: (context, state) => PlaylistDetailPage(
                      playlistId: int.parse(state.pathParameters['id']!),
                      openAddTracksOnOpen:
                          state.uri.queryParameters[PlaylistDetailPage
                              .addTracksQuery] ==
                          '1',
                    ),
                    routes: [
                      GoRoute(
                        path: 'search',
                        pageBuilder: (context, state) => _slideInPage(
                          key: state.pageKey,
                          child: PlaylistSearchPage(
                            playlistId: int.parse(state.pathParameters['id']!),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          // 「搜尋」分頁:搜尋整個音樂庫(曲目與播放清單)。
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: PlaylistSearchPage.searchTabPath,
                builder: (context, state) => const BackToLibraryScope(
                  child: PlaylistSearchPage(playlistId: null, isTabRoot: true),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) =>
                    const BackToLibraryScope(child: ProfilePage()),
                // 子頁全螢幕顯示:掛在 root navigator,蓋過 shell 的底部導覽列。
                routes: [
                  GoRoute(
                    path: 'account',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => const AccountPage(),
                  ),
                  GoRoute(
                    path: 'statistics',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => const StatisticsPage(),
                  ),
                  GoRoute(
                    path: 'settings',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => const SettingsPage(),
                    routes: [
                      GoRoute(
                        path: 'language',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) => const LanguagePage(),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'about',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => const AboutPage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
  // 路由變化記 GA screen_view(含底部分頁切換)。
  ref.onDispose(bindAnalyticsScreenTracking(router));
  return router;
});
