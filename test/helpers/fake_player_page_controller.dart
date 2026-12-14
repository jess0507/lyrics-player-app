import 'package:flutter/widgets.dart';
import 'package:seek_player/features/player/providers/player_page_controller.dart';

/// 測試用的播放頁開關:不真的開全螢幕播放頁(它需要完整的播放器),
/// 只記錄被要求開啟的次數。
class FakePlayerPageController extends PlayerPageController {
  int openCount = 0;

  @override
  Future<void> open(BuildContext context) async => openCount++;
}
