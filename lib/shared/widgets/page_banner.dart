import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/content_container.dart';

/// Full-width photographic banner used at the top of inner pages.
class PageBanner extends StatelessWidget {
  const PageBanner({
    super.key,
    required this.photoId,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.alignment = Alignment.center,
  });

  final String photoId;
  final String eyebrow;
  final String title;
  final String? subtitle;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final height =
        Responsive.value<double>(context, mobile: 340, tablet: 400, desktop: 460);
    final titleSize =
        Responsive.value<double>(context, mobile: 44, tablet: 64, desktop: 84);

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppNetworkImage(
            photoId: photoId,
            requestWidth: 2000,
            alignment: alignment,
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppColors.steelDeep.withValues(alpha: 0.88),
                  AppColors.steelDeep.withValues(alpha: 0.45),
                ],
              ),
            ),
          ),
          ContentContainer(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eyebrow.toUpperCase(),
                  style: AppText.eyebrow(color: AppColors.copperBright),
                ),
                const SizedBox(height: 14),
                Text(
                  title.toUpperCase(),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.display(size: titleSize, color: AppColors.white),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 16),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Text(
                      subtitle!,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.body(
                        size: 17,
                        color: AppColors.textOnDark,
                      ),
                    ),
                  ),
                ],
                SizedBox(
                  height: Responsive.value<double>(
                    context,
                    mobile: 40,
                    tablet: 56,
                    desktop: 72,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
