import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/storage/app_database.dart';

/// 於 main() 以 overrideWithValue 注入已開啟的實體。
final appDatabaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('appDatabaseProvider 必須被覆寫'),
);
