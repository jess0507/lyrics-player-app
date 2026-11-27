import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/bookmarks/services/bookmark_repository.dart';

/// 本機全部書籤(Isar 即時監聽)。
final bookmarkEntitiesProvider = StreamProvider<List<BookmarkEntity>>(
  (ref) => ref.watch(bookmarkRepositoryProvider).watchAll(),
);
