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

class $FontsGen {
  const $FontsGen();

  /// Directory path: fonts/avenir
  $FontsAvenirGen get avenir => const $FontsAvenirGen();
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/exclamation.svg
  SvgGenImage get exclamation =>
      const SvgGenImage('assets/icons/exclamation.svg');

  /// File path: assets/icons/scan.svg
  SvgGenImage get scan => const SvgGenImage('assets/icons/scan.svg');

  /// File path: assets/icons/search.svg
  SvgGenImage get search => const SvgGenImage('assets/icons/search.svg');

  /// List of all assets
  List<SvgGenImage> get values => [exclamation, scan, search];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/anker_soundcore.png
  AssetGenImage get ankerSoundcore =>
      const AssetGenImage('assets/images/anker_soundcore.png');

  /// File path: assets/images/casper.png
  AssetGenImage get casper => const AssetGenImage('assets/images/casper.png');

  /// File path: assets/images/dreamworks.png
  AssetGenImage get dreamworks =>
      const AssetGenImage('assets/images/dreamworks.png');

  /// File path: assets/images/hub_mart.png
  AssetGenImage get hubMart =>
      const AssetGenImage('assets/images/hub_mart.png');

  /// File path: assets/images/image_stores.svg
  SvgGenImage get imageStores =>
      const SvgGenImage('assets/images/image_stores.svg');

  /// File path: assets/images/iphone_12.png
  AssetGenImage get iphone12 =>
      const AssetGenImage('assets/images/iphone_12.png');

  /// File path: assets/images/iphone_xr.png
  AssetGenImage get iphoneXr =>
      const AssetGenImage('assets/images/iphone_xr.png');

  /// File path: assets/images/just_fones.png
  AssetGenImage get justFones =>
      const AssetGenImage('assets/images/just_fones.png');

  /// File path: assets/images/just_used.png
  AssetGenImage get justUsed =>
      const AssetGenImage('assets/images/just_used.png');

  /// File path: assets/images/justrite.png
  AssetGenImage get justrite =>
      const AssetGenImage('assets/images/justrite.png');

  /// File path: assets/images/nokia_g20.png
  AssetGenImage get nokiaG20 =>
      const AssetGenImage('assets/images/nokia_g20.png');

  /// File path: assets/images/ogabassey.png
  AssetGenImage get ogabasseyPng =>
      const AssetGenImage('assets/images/ogabassey.png');

  /// File path: assets/images/ogabassey.svg
  SvgGenImage get ogabasseySvg =>
      const SvgGenImage('assets/images/ogabassey.svg');

  /// File path: assets/images/okay_fones.svg
  SvgGenImage get okayFones =>
      const SvgGenImage('assets/images/okay_fones.svg');

  /// File path: assets/images/orile.png
  AssetGenImage get orile => const AssetGenImage('assets/images/orile.png');

  /// File path: assets/images/pointek.png
  AssetGenImage get pointek => const AssetGenImage('assets/images/pointek.png');

  /// File path: assets/images/slot.png
  AssetGenImage get slot => const AssetGenImage('assets/images/slot.png');

  /// List of all assets
  List<dynamic> get values => [
    ankerSoundcore,
    casper,
    dreamworks,
    hubMart,
    imageStores,
    iphone12,
    iphoneXr,
    justFones,
    justUsed,
    justrite,
    nokiaG20,
    ogabasseyPng,
    ogabasseySvg,
    okayFones,
    orile,
    pointek,
    slot,
  ];
}

class $FontsAvenirGen {
  const $FontsAvenirGen();

  /// File path: fonts/avenir/Avenir_Black.ttf
  String get avenirBlack => 'fonts/avenir/Avenir_Black.ttf';

  /// File path: fonts/avenir/Avenir_Book.ttf
  String get avenirBook => 'fonts/avenir/Avenir_Book.ttf';

  /// File path: fonts/avenir/Avenir_Heavy.ttf
  String get avenirHeavy => 'fonts/avenir/Avenir_Heavy.ttf';

  /// File path: fonts/avenir/Avenir_Light.ttf
  String get avenirLight => 'fonts/avenir/Avenir_Light.ttf';

  /// File path: fonts/avenir/Avenir_Regular.ttf
  String get avenirRegular => 'fonts/avenir/Avenir_Regular.ttf';

  /// List of all assets
  List<String> get values => [
    avenirBlack,
    avenirBook,
    avenirHeavy,
    avenirLight,
    avenirRegular,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $FontsGen fonts = $FontsGen();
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
