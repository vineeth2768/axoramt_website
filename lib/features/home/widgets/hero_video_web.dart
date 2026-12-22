import 'dart:ui_web' as ui_web;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

/// Native `<video>` element that covers its box. It stays transparent until
/// playback starts, so whatever is behind it acts as the poster, including
/// when the browser blocks autoplay or the file fails to load.
class HeroVideo extends StatelessWidget {
  const HeroVideo({super.key, required this.asset});

  /// Flutter asset path of an MP4 (H.264) file.
  final String asset;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: IgnorePointer(
        child: HtmlElementView.fromTagName(
          // A new asset needs a new element.
          key: ValueKey(asset),
          tagName: 'video',
          hitTestBehavior: PlatformViewHitTestBehavior.transparent,
          onElementCreated: (element) =>
              _configure(element as web.HTMLVideoElement),
        ),
      ),
    );
  }

  void _configure(web.HTMLVideoElement video) {
    video
      // Browsers only autoplay muted, inline video.
      ..muted = true
      ..autoplay = true
      ..loop = true
      ..playsInline = true
      ..disablePictureInPicture = true
      ..src = ui_web.assetManager.getAssetUrl(asset);
    video.setAttribute('aria-hidden', 'true');
    video.style
      ..width = '100%'
      ..height = '100%'
      ..objectFit = 'cover'
      // Copper duotone that matches the poster behind it.
      ..filter = 'grayscale(1) contrast(0.75) brightness(1.1) sepia(1) '
          'saturate(1.6) hue-rotate(-20deg)'
      ..pointerEvents = 'none'
      ..opacity = '0'
      ..transition = 'opacity 600ms ease';
    video.onPlaying.first.then((_) => video.style.opacity = '1');
  }
}
