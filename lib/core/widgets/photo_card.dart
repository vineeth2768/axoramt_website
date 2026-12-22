import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'app_network_image.dart';
import 'arrow_link.dart';
import 'hover_builder.dart';

/// Darkened photo with white copy on top; the whole card is clickable.
class PhotoCard extends StatelessWidget {
  const PhotoCard({
    super.key,
    required this.photoId,
    required this.title,
    required this.onTap,
    this.label,
    this.description,
    this.link,
    this.padding = 30,
    this.titleSize = 30,
  });

  final String photoId;
  final String title;
  final VoidCallback onTap;

  /// Small line above the title.
  final String? label;
  final String? description;

  /// Text of the bottom link; only an arrow is drawn when null.
  final String? link;
  final double padding;
  final double titleSize;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: title,
      excludeSemantics: true,
      onTap: onTap,
      child: HoverBuilder(
        builder: (context, hovered) => GestureDetector(
          onTap: onTap,
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedScale(
                  scale: hovered ? 1.05 : 1,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                  child: AppNetworkImage(photoId: photoId, requestWidth: 900),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  color: hovered
                      ? AppColors.copperDark.withValues(alpha: 0.88)
                      : AppColors.steelDeep.withValues(alpha: 0.58),
                ),
                Padding(
                  padding: EdgeInsets.all(padding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (label != null) ...[
                        Text(
                          label!.toUpperCase(),
                          style: AppText.eyebrow(color: AppColors.white),
                        ),
                        const SizedBox(height: 28),
                      ],
                      Text(
                        title.toUpperCase(),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.display(
                          size: titleSize,
                          color: AppColors.white,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Expanded(
                        child: description == null
                            ? const SizedBox.shrink()
                            : Text(
                                description!,
                                maxLines: 5,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.body(
                                  size: 15,
                                  color: AppColors.white,
                                  height: 1.65,
                                ),
                              ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: link == null
                            ? const LongArrow(color: AppColors.white)
                            : ArrowLink(
                                label: link!,
                                onTap: null,
                                color: AppColors.white,
                                size: 16,
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
