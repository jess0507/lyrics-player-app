import 'package:drift/native.dart';
import 'package:seek_player/core/storage/app_database.dart';

/// 測試用的記憶體資料庫(每次呼叫都是全新、空的);用完記得 `close()`。
AppDatabase openTestDatabase() => AppDatabase(NativeDatabase.memory());
