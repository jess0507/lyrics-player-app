import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/library_section_controller.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';

/// 從其他主分頁回到「媒體庫」時,若停在歌曲區塊就靜默重掃一次音樂庫
/// (點底部導覽或按返回鍵回來都算)。在媒體庫內切換區塊的重掃由
/// LocalMusicTrackList 負責。
class SongsRescanOnReturn extends ConsumerStatefulWidget {
  const SongsRescanOnReturn({
    super.key,
    required this.onLibrary,
    required this.child,
  });

  /// 目前是否在「媒體庫」分頁。
  final bool onLibrary;
  final Widget child;

  @override
  ConsumerState<SongsRescanOnReturn> createState() =>
      _SongsRescanOnReturnState();
}

class _SongsRescanOnReturnState extends ConsumerState<SongsRescanOnReturn> {
  @override
  void didUpdateWidget(SongsRescanOnReturn oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.onLibrary || oldWidget.onLibrary) return;
    if (ref.read(librarySectionProvider) != LibrarySection.localMusic) return;
    // build 階段不能改 provider 狀態,排到這一幀之後。
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(musicLibraryProvider.notifier).refreshIfGranted();
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
