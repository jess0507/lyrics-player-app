import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/files/file_picker_guard.dart';
import 'package:path_provider/path_provider.dart';
import 'package:seek_player/features/cover/providers/track_cover_color_provider.dart';
import 'package:seek_player/features/cover/providers/track_cover_provider.dart';
import 'package:seek_player/features/cover/services/cover_color.dart';
import 'package:seek_player/features/cover/services/track_cover_repository.dart';
import 'package:seek_player/features/music_list/models/track_entity.dart';

/// 設定封面失敗原因,供 UI 映射到對應的 l10n 失敗訊息。
enum CoverImportError { tooLarge, unreadable, unsupported }

/// 設定封面失敗;UI 以 [error] 決定 toast 文案。使用者取消選圖不是失敗,
/// 由 [CoverImportService.pickAndSetForTrack] 回 false 表示。
class CoverImportException implements Exception {
  const CoverImportException(
    this.error, {
    this.message,
    this.reportable = true,
  });

  final CoverImportError error;

  /// 是否值得送錯誤回報。使用者選到音檔 / 影片這類明顯不是圖片的檔案時為
  /// false:那是選錯檔,不是需要追的錯誤,只提示使用者即可。
  final bool reportable;

  /// 供錯誤回報用的細節(檔案大小 / 副檔名等),不是 UI 文案。
  final String? message;

  @override
  String toString() =>
      'CoverImportException(${error.name}'
      '${message == null ? '' : ', $message'})';
}

/// 自訂封面:挑圖 → 複製到 app 文件夾 `covers/` → 寫進該曲的 TrackEntity。
/// 「新增」與「更換」共用本路徑,差別只在動作前先刪掉舊圖檔(避免孤兒檔)。
class CoverImportService {
  CoverImportService(this._ref);

  final Ref _ref;

  /// 圖檔大小上限約 10MB,超過拒收。
  static const _maxBytes = 10 * 1024 * 1024;

  /// 明顯不是圖片的副檔名(音檔 / 影片)。部分檔案管理器不遵守 `image/*`
  /// 過濾,使用者仍選得到這些檔;解碼失敗時視為選錯檔,不送錯誤回報。
  static const _nonImageExtensions = {
    '.mp3', '.m4a', '.aac', '.flac', '.wav', '.ogg', '.opus', '.wma', //
    '.amr', '.mid', '.midi', '.ape', '.aiff', '.m4b',
    '.mp4', '.m4v', '.mov', '.mkv', '.webm', '.avi', '.3gp', '.flv', '.wmv',
  };

  /// 為 [trackId] 挑一張封面並設定。回傳 true 表示已設定;false 表示使用者
  /// 取消選圖,或該曲沒有 TrackEntity(暫時曲目)無法設定。
  /// 失敗(過大 / 無法讀取 / 格式不支援)拋 [CoverImportException]。
  Future<bool> pickAndSetForTrack(String trackId) async {
    final picked = await FilePickerGuard.run(
      () => FilePicker.pickFiles(type: FileType.image),
    );
    final file = picked?.files.singleOrNull;
    if (file == null || file.path == null) return false; // 取消

    if (file.size > _maxBytes) {
      throw CoverImportException(
        CoverImportError.tooLarge,
        message:
            'size=${file.size}B > max=${_maxBytes}B, '
            'ext=${_extension(file.name)}',
      );
    }

    final source = File(file.path!);
    final bytes = await _read(source);
    final ext = _extension(file.name);
    await _ensureDecodable(bytes, ext);

    final dir = await _coversDir();
    final dest = File(
      '${dir.path}/${DateTime.now().millisecondsSinceEpoch}$ext',
    );
    await dest.writeAsBytes(bytes, flush: true);

    final repo = _ref.read(trackCoverRepositoryProvider);
    final oldPath = (await repo.findByTrackId(trackId))?.coverImagePath;

    // 設定當下即算好主色並一併存入,讓播放頁切到本曲時可直接取用。
    final color = await extractCoverColor(dest);
    final saved = await repo.setCover(
      trackId,
      imagePath: dest.path,
      colorValue: color?.toARGB32(),
    );
    if (!saved) {
      await _deleteOldFile(dest.path);
      return false;
    }
    await _deleteOldFile(oldPath);
    _ref.invalidate(trackCoverProvider(trackId));
    _ref.invalidate(trackCoverColorProvider(trackId));
    return true;
  }

  /// 移除 [trackId] 的自訂封面(刪圖檔 + 紀錄)。
  Future<void> removeForTrack(String trackId) async {
    final repo = _ref.read(trackCoverRepositoryProvider);
    await _deleteOldFile((await repo.findByTrackId(trackId))?.coverImagePath);
    await repo.clearCover(trackId);
    _ref.invalidate(trackCoverProvider(trackId));
    _ref.invalidate(trackCoverColorProvider(trackId));
  }

  /// 曲目 entity 被刪除後([removed],音檔已不存在)清掉它們的封面圖檔。
  /// 同 trackId 還有別的檔案在用同一張封面時保留。刪不掉不影響掃描。
  Future<void> cleanUpRemovedTracks(List<TrackEntity> removed) async {
    final paths = {
      for (final e in removed)
        if (e.coverImagePath != null) e.coverImagePath!,
    };
    if (paths.isEmpty) return;
    final referenced =
        (await _ref.read(trackCoverRepositoryProvider).coverPathsByTrackId())
            .values
            .toSet();
    for (final path in paths.difference(referenced)) {
      try {
        await _deleteOldFile(path);
      } on FileSystemException catch (_) {
        // 留下孤兒圖檔無妨。
      }
    }
    for (final trackId in {for (final e in removed) e.trackId}) {
      _ref.invalidate(trackCoverProvider(trackId));
      _ref.invalidate(trackCoverColorProvider(trackId));
    }
  }

  /// 為既有封面中尚未快取主色者背景補算並寫回,避免之後切歌時才即時解析
  /// 造成卡頓。載入音樂後 fire-and-forget 呼叫;best-effort,單張失敗略過。
  Future<void> backfillMissingColors() async {
    final repo = _ref.read(trackCoverRepositoryProvider);
    for (final entity in await repo.findMissingColor()) {
      final file = File(entity.coverImagePath!);
      if (!file.existsSync()) continue;
      final color = await extractCoverColor(file);
      if (color == null) continue;
      await repo.setColor(entity.trackId, color.toARGB32());
      _ref.invalidate(trackCoverColorProvider(entity.trackId));
    }
  }

  /// 確認 [bytes] 是引擎解得開的圖;解不開(HEIC / SVG 等不支援的格式、
  /// 或檔案損毀)就拒收。否則壞圖會被存成封面,之後每次顯示都解碼失敗。
  Future<void> _ensureDecodable(Uint8List bytes, String ext) async {
    try {
      // 只為驗證,降採樣解碼以免大圖佔記憶體。
      final codec = await ui.instantiateImageCodec(bytes, targetWidth: 100);
      try {
        (await codec.getNextFrame()).image.dispose();
      } finally {
        codec.dispose();
      }
    } catch (e) {
      throw CoverImportException(
        CoverImportError.unsupported,
        message: 'ext=$ext, size=${bytes.length}B, $e',
        reportable: !_nonImageExtensions.contains(ext),
      );
    }
  }

  Future<Uint8List> _read(File source) async {
    try {
      return await source.readAsBytes();
    } on FileSystemException catch (e) {
      throw CoverImportException(CoverImportError.unreadable, message: '$e');
    }
  }

  Future<Directory> _coversDir() async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory('${docs.path}/covers');
    if (!dir.existsSync()) await dir.create(recursive: true);
    return dir;
  }

  /// 取副檔名(含 `.`,小寫);無副檔名回 `.img`。
  String _extension(String name) {
    final dot = name.lastIndexOf('.');
    if (dot <= 0 || dot == name.length - 1) return '.img';
    return name.substring(dot).toLowerCase();
  }

  /// 刪除舊封面圖檔;路徑為空或檔案已不在皆靜默略過。
  Future<void> _deleteOldFile(String? path) async {
    if (path == null) return;
    final old = File(path);
    if (old.existsSync()) await old.delete();
  }
}

final coverImportServiceProvider = Provider<CoverImportService>(
  (ref) => CoverImportService(ref),
);
