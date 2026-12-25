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

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/Home.svg
  SvgGenImage get home => const SvgGenImage('assets/icons/Home.svg');

  /// File path: assets/icons/back-right.svg
  SvgGenImage get backRight => const SvgGenImage('assets/icons/back-right.svg');

  /// File path: assets/icons/back.svg
  SvgGenImage get back => const SvgGenImage('assets/icons/back.svg');

  /// File path: assets/icons/close.svg
  SvgGenImage get close => const SvgGenImage('assets/icons/close.svg');

  /// File path: assets/icons/lang.svg
  SvgGenImage get lang => const SvgGenImage('assets/icons/lang.svg');

  /// File path: assets/icons/search.png
  AssetGenImage get search => const AssetGenImage('assets/icons/search.png');

  /// File path: assets/icons/them.svg
  SvgGenImage get them => const SvgGenImage('assets/icons/them.svg');

  /// List of all assets
  List<dynamic> get values => [
    home,
    backRight,
    back,
    close,
    lang,
    search,
    them,
  ];
}

class $AssetsImgsGen {
  const $AssetsImgsGen();

  /// Directory path: assets/imgs/category
  $AssetsImgsCategoryGen get category => const $AssetsImgsCategoryGen();

  /// File path: assets/imgs/splash_dart.png
  AssetGenImage get splashDart =>
      const AssetGenImage('assets/imgs/splash_dart.png');

  /// File path: assets/imgs/splash_light.png
  AssetGenImage get splashLight =>
      const AssetGenImage('assets/imgs/splash_light.png');

  /// List of all assets
  List<AssetGenImage> get values => [splashDart, splashLight];
}

class $AssetsLottieGen {
  const $AssetsLottieGen();

  /// File path: assets/lottie/loading.json
  String get loading => 'assets/lottie/loading.json';

  /// List of all assets
  List<String> get values => [loading];
}

class $AssetsImgsCategoryGen {
  const $AssetsImgsCategoryGen();

  /// File path: assets/imgs/category/busniess.png
  AssetGenImage get busniess =>
      const AssetGenImage('assets/imgs/category/busniess.png');

  /// File path: assets/imgs/category/busniess_dark.png
  AssetGenImage get busniessDark =>
      const AssetGenImage('assets/imgs/category/busniess_dark.png');

  /// File path: assets/imgs/category/entertainment.png
  AssetGenImage get entertainment =>
      const AssetGenImage('assets/imgs/category/entertainment.png');

  /// File path: assets/imgs/category/entertainment_dark.png
  AssetGenImage get entertainmentDark =>
      const AssetGenImage('assets/imgs/category/entertainment_dark.png');

  /// File path: assets/imgs/category/general.png
  AssetGenImage get general =>
      const AssetGenImage('assets/imgs/category/general.png');

  /// File path: assets/imgs/category/general_dark.png
  AssetGenImage get generalDark =>
      const AssetGenImage('assets/imgs/category/general_dark.png');

  /// File path: assets/imgs/category/helth.png
  AssetGenImage get helth =>
      const AssetGenImage('assets/imgs/category/helth.png');

  /// File path: assets/imgs/category/helth_dark.png
  AssetGenImage get helthDark =>
      const AssetGenImage('assets/imgs/category/helth_dark.png');

  /// File path: assets/imgs/category/science.png
  AssetGenImage get science =>
      const AssetGenImage('assets/imgs/category/science.png');

  /// File path: assets/imgs/category/science_dark.png
  AssetGenImage get scienceDark =>
      const AssetGenImage('assets/imgs/category/science_dark.png');

  /// File path: assets/imgs/category/sport.png
  AssetGenImage get sport =>
      const AssetGenImage('assets/imgs/category/sport.png');

  /// File path: assets/imgs/category/sport_dark.png
  AssetGenImage get sportDark =>
      const AssetGenImage('assets/imgs/category/sport_dark.png');

  /// File path: assets/imgs/category/technology.png
  AssetGenImage get technology =>
      const AssetGenImage('assets/imgs/category/technology.png');

  /// File path: assets/imgs/category/technology_dark.png
  AssetGenImage get technologyDark =>
      const AssetGenImage('assets/imgs/category/technology_dark.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    busniess,
    busniessDark,
    entertainment,
    entertainmentDark,
    general,
    generalDark,
    helth,
    helthDark,
    science,
    scienceDark,
    sport,
    sportDark,
    technology,
    technologyDark,
  ];
}

abstract final class Assets {
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImgsGen imgs = $AssetsImgsGen();
  static const $AssetsLottieGen lottie = $AssetsLottieGen();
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
