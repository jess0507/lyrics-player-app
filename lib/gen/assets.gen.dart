// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconGen {
  const $AssetsIconGen();

  /// File path: assets/icon/app_logo.png
  AssetGenImage get appLogoPng =>
      const AssetGenImage('assets/icon/app_logo.png');

  /// File path: assets/icon/app_logo.svg
  SvgGenImage get appLogoSvg => const SvgGenImage('assets/icon/app_logo.svg');

  /// File path: assets/icon/app_logo_512.png
  AssetGenImage get appLogo512 =>
      const AssetGenImage('assets/icon/app_logo_512.png');

  /// File path: assets/icon/app_logo_adaptive.png
  AssetGenImage get appLogoAdaptive =>
      const AssetGenImage('assets/icon/app_logo_adaptive.png');

  /// File path: assets/icon/app_logo_android12.png
  AssetGenImage get appLogoAndroid12 =>
      const AssetGenImage('assets/icon/app_logo_android12.png');

  /// File path: assets/icon/app_logo_android12_dark.png
  AssetGenImage get appLogoAndroid12Dark =>
      const AssetGenImage('assets/icon/app_logo_android12_dark.png');

  /// File path: assets/icon/app_logo_dark.png
  AssetGenImage get appLogoDark =>
      const AssetGenImage('assets/icon/app_logo_dark.png');

  /// File path: assets/icon/app_logo_icon.png
  AssetGenImage get appLogoIcon =>
      const AssetGenImage('assets/icon/app_logo_icon.png');

  /// File path: assets/icon/arrow_down.svg
  SvgGenImage get arrowDown => const SvgGenImage('assets/icon/arrow_down.svg');

  /// File path: assets/icon/clock.svg
  SvgGenImage get clock => const SvgGenImage('assets/icon/clock.svg');

  /// File path: assets/icon/edit.svg
  SvgGenImage get edit => const SvgGenImage('assets/icon/edit.svg');

  /// File path: assets/icon/google.svg
  SvgGenImage get google => const SvgGenImage('assets/icon/google.svg');

  /// File path: assets/icon/heart.svg
  SvgGenImage get heart => const SvgGenImage('assets/icon/heart.svg');

  /// File path: assets/icon/heart_filled.svg
  SvgGenImage get heartFilled =>
      const SvgGenImage('assets/icon/heart_filled.svg');

  /// File path: assets/icon/image.svg
  SvgGenImage get image => const SvgGenImage('assets/icon/image.svg');

  /// File path: assets/icon/music.svg
  SvgGenImage get music => const SvgGenImage('assets/icon/music.svg');

  /// File path: assets/icon/music_outline.svg
  SvgGenImage get musicOutline =>
      const SvgGenImage('assets/icon/music_outline.svg');

  /// File path: assets/icon/play.svg
  SvgGenImage get play => const SvgGenImage('assets/icon/play.svg');

  /// File path: assets/icon/playlist.svg
  SvgGenImage get playlist => const SvgGenImage('assets/icon/playlist.svg');

  /// File path: assets/icon/rewind_left.svg
  SvgGenImage get rewindLeft =>
      const SvgGenImage('assets/icon/rewind_left.svg');

  /// File path: assets/icon/rewind_right.svg
  SvgGenImage get rewindRight =>
      const SvgGenImage('assets/icon/rewind_right.svg');

  /// File path: assets/icon/search.svg
  SvgGenImage get search => const SvgGenImage('assets/icon/search.svg');

  /// File path: assets/icon/search_filled.svg
  SvgGenImage get searchFilled =>
      const SvgGenImage('assets/icon/search_filled.svg');

  /// File path: assets/icon/skip_back.svg
  SvgGenImage get skipBack => const SvgGenImage('assets/icon/skip_back.svg');

  /// File path: assets/icon/skip_forward.svg
  SvgGenImage get skipForward =>
      const SvgGenImage('assets/icon/skip_forward.svg');

  /// File path: assets/icon/sparkle_filled.svg
  SvgGenImage get sparkleFilled =>
      const SvgGenImage('assets/icon/sparkle_filled.svg');

  /// File path: assets/icon/sparkle_outline.svg
  SvgGenImage get sparkleOutline =>
      const SvgGenImage('assets/icon/sparkle_outline.svg');

  /// File path: assets/icon/trash.svg
  SvgGenImage get trash => const SvgGenImage('assets/icon/trash.svg');

  /// List of all assets
  List<dynamic> get values => [
    appLogoPng,
    appLogoSvg,
    appLogo512,
    appLogoAdaptive,
    appLogoAndroid12,
    appLogoAndroid12Dark,
    appLogoDark,
    appLogoIcon,
    arrowDown,
    clock,
    edit,
    google,
    heart,
    heartFilled,
    image,
    music,
    musicOutline,
    play,
    playlist,
    rewindLeft,
    rewindRight,
    search,
    searchFilled,
    skipBack,
    skipForward,
    sparkleFilled,
    sparkleOutline,
    trash,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/empty_state.svg
  SvgGenImage get emptyState =>
      const SvgGenImage('assets/images/empty_state.svg');

  /// List of all assets
  List<SvgGenImage> get values => [emptyState];
}

class Assets {
  const Assets._();

  static const $AssetsIconGen icon = $AssetsIconGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const String shorebird = 'shorebird.yaml';

  /// List of all assets
  static List<String> get values => [shorebird];
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
