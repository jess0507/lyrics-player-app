import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/shared/widgets/back_to_library_scope.dart';

/// 與 app_router 相同的分支順序:工具(0)、媒體庫(1)、個人(2)。
GoRouter _buildRouter() {
  return GoRouter(
    initialLocation: '/library',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => Scaffold(
          body: BackToLibraryScope(navigationShell: shell, child: shell),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/tools',
                builder: (context, state) => const Text('tools'),
                routes: [
                  GoRoute(
                    path: 'tasks',
                    builder: (context, state) => const Text('tasks'),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/library',
                builder: (context, state) => const Text('library'),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const Text('profile'),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

String _location(GoRouter router) =>
    router.routerDelegate.currentConfiguration.uri.path;

void main() {
  testWidgets('其他分頁的根頁按返回鍵會回到媒體庫', (tester) async {
    final router = _buildRouter();
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));

    for (final path in ['/tools', '/profile']) {
      router.go(path);
      await tester.pumpAndSettle();
      expect(_location(router), path);

      // 返回鍵被 app 處理(true),且切回媒體庫。
      expect(await tester.binding.handlePopRoute(), isTrue);
      await tester.pumpAndSettle();
      expect(_location(router), '/library');
    }
  });

  testWidgets('媒體庫根頁按返回鍵交還系統(離開 app)', (tester) async {
    final router = _buildRouter();
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(await tester.binding.handlePopRoute(), isFalse);
    expect(_location(router), '/library');
  });

  testWidgets('分頁內有子頁時先關子頁,再按一次才回媒體庫', (tester) async {
    final router = _buildRouter();
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));

    router.go('/tools/tasks');
    await tester.pumpAndSettle();

    expect(await tester.binding.handlePopRoute(), isTrue);
    await tester.pumpAndSettle();
    expect(_location(router), '/tools');

    expect(await tester.binding.handlePopRoute(), isTrue);
    await tester.pumpAndSettle();
    expect(_location(router), '/library');
  });
}
