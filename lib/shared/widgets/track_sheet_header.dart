import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/cover/providers/track_artwork_provider.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/shared/widgets/cover_image.dart';
import 'package:seek_player/shared/widgets/sheet_header.dart';

/// 封面縮圖邊長。
const double _kCoverSize = 48;

/// 曲目操作表單的標題列:封面縮圖 + 曲名。沒有封面(或封面解不開)時
/// 只顯示曲名,不放佔位圖。
class TrackSheetHeader extends ConsumerWidget {
  const TrackSheetHeader({super.key, required this.track});

  final Track track;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cover = ref.watch(trackArtworkProvider(track.trackId)).valueOrNull;
    return SheetHeader(
      title: track.title,
      leading: cover == null
          ? null
          : CoverImage(
              image: cover,
              width: _kCoverSize,
              height: _kCoverSize,
              // 解不開時視同沒有封面:連同間距一起不顯示。
              fallback: const SizedBox.shrink(),
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
                  Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: child,
                    ),
                  ),
            ),
    );
  }
}
