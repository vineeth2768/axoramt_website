import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../theme/app_colors.dart';
import '../utils/image_urls.dart';

/// Cached, size-aware network photo or bundled local asset with a neutral
/// placeholder and a branded fallback if the image cannot load.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.photoId,
    this.requestWidth = 1200,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.semanticLabel,
  });

  /// Local asset path (e.g. `assets/...`) or Unsplash photo id (see [ImageUrls]).
  final String photoId;

  /// Pixel width requested from the CDN – keep close to the rendered size.
  final int requestWidth;
  final BoxFit fit;
  final Alignment alignment;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final Widget image = photoId.startsWith('assets/')
        ? Image.asset(
            photoId,
            fit: fit,
            alignment: alignment,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) => const _ImageFallback(),
          )
        : CachedNetworkImage(
            imageUrl: ImageUrls.unsplash(photoId, width: requestWidth),
            fit: fit,
            alignment: alignment,
            width: double.infinity,
            height: double.infinity,
            fadeInDuration: const Duration(milliseconds: 300),
            placeholder: (context, url) =>
                const ColoredBox(color: AppColors.surfaceAlt),
            errorWidget: (context, url, error) => const _ImageFallback(),
          );
    if (semanticLabel == null) return ExcludeSemantics(child: image);
    return Semantics(label: semanticLabel, image: true, child: image);
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surfaceAlt,
      child: Center(
        child: Opacity(
          opacity: 0.35,
          child: Image.asset(AppConstants.logoMarkAsset, width: 64),
        ),
      ),
    );
  }
}
