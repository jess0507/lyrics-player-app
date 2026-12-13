import 'dart:ffi' show Abi;
import 'dart:io';

import 'package:isar_community/isar.dart';

/// Isar 開啟失敗時蒐集的診斷資訊(key → value),供 Crashlytics 自訂金鑰使用。
///
/// 主要用來判讀 `MDBX_INCOMPATIBLE`:libmdbx 在 kernel 過舊(< 3.16)、
/// 資料檔格式 / 位元數不符、或鎖檔狀態異常時都會回這個錯,單看錯誤訊息
/// 分不出來,所以把 kernel 版本、ABI 與資料檔狀態一併記下。
///
/// 蒐集過程的任何例外都只記成該欄位的值,不往外拋——診斷不能蓋掉原本的錯誤。
Future<Map<String, String>> collectIsarOpenDiagnostics({
  required String directory,
  required String name,
  required Object error,
}) async {
  final info = <String, String>{
    'isar_open_error': _truncate(error.toString()),
    'isar_version': Isar.version,
    // Android 上為 uname 的 "sysname release version",含 Linux kernel 版本。
    'isar_os_version': _guard(() => Platform.operatingSystemVersion),
    'isar_abi': _guard(() => Abi.current().toString()),
    'isar_dart_version': _guard(() => Platform.version),
  };

  final dbFile = File('$directory/$name.isar');
  final lockFile = File('$directory/$name.isar.lock');
  info['isar_db_file'] = await _describeFile(dbFile);
  info['isar_lock_file'] = await _describeFile(lockFile);
  info['isar_db_head'] = await _headHex(dbFile, 64);
  info['isar_dir_listing'] = await _listDirectory(directory, name);
  return info;
}

String _guard(String Function() read) {
  try {
    return _truncate(read());
  } catch (e) {
    return 'error: $e';
  }
}

/// Crashlytics 自訂金鑰的值上限約 1024 字元,保守截到 900。
String _truncate(String value) =>
    value.length <= 900 ? value : value.substring(0, 900);

Future<String> _describeFile(File file) async {
  try {
    if (!await file.exists()) return 'missing';
    final stat = await file.stat();
    return 'size=${stat.size} modified=${stat.modified.toIso8601String()} '
        'mode=${stat.modeString()}';
  } catch (e) {
    return _truncate('error: $e');
  }
}

/// 資料檔開頭的位元組(hex):含 MDBX 的 magic / 版本與 page size,
/// 可判斷檔案是否由不同版本或不同位元數的 libmdbx 建立、或已損毀。
Future<String> _headHex(File file, int length) async {
  try {
    if (!await file.exists()) return 'missing';
    final raf = await file.open();
    try {
      final bytes = await raf.read(length);
      return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    } finally {
      await raf.close();
    }
  } catch (e) {
    return _truncate('error: $e');
  }
}

Future<String> _listDirectory(String directory, String name) async {
  try {
    final entries = <String>[];
    await for (final entity in Directory(directory).list()) {
      final base = entity.uri.pathSegments.lastWhere(
        (s) => s.isNotEmpty,
        orElse: () => '',
      );
      if (!base.startsWith(name)) continue;
      final size = entity is File ? (await entity.stat()).size : -1;
      entries.add('$base:$size');
    }
    return entries.isEmpty ? 'empty' : _truncate(entries.join(', '));
  } catch (e) {
    return _truncate('error: $e');
  }
}
