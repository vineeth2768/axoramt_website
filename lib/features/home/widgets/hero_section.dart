import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/content_container.dart';
import '../../../data/demo_data/company_content.dart';
import 'hero_video.dart';

/// Copper-toned video to the right of the rail, with an oversized headline
/// hanging over its bottom edge, followed by a short introduction.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  /// Maps black to copper and white to white, like the video's CSS filter.
  static const _duotone = ColorFilter.matrix(<double>[
    0.121, 0.407, 0.041, 0, 110, //
    0.171, 0.575, 0.058, 0, 50, //
    0.196, 0.659, 0.066, 0, 20, //
    0, 0, 0, 1, 0,
  ]);

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final isMobile = Responsive.isMobile(context);
    final left = Responsive.contentLeft(context);
    final available = screen.width - left - Responsive.gutter(context);
    // The longest line measures about 9.6 em.
    final titleSize = math.min(100.0, available / 9.6);
    final mediaHeight = isMobile
        ? 260.0
        : (screen.height - Responsive.headerHeight - 190).clamp(380.0, 820.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: mediaHeight + titleSize * 0.65,
          child: Stack(
            children: [
              Positioned(
                left: Responsive.rail(context),
                right: 0,
                top: 0,
                height: mediaHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const ColorFiltered(
                      colorFilter: _duotone,
                      child: AppNetworkImage(
                        photoId: AppConstants.heroPosterAsset,
                        semanticLabel:
                            'Tower cranes working on a construction site',
                      ),
                    ),
                    // The poster above stays visible until the video starts,
                    // and for visitors who prefer reduced motion.
                    if (!MediaQuery.disableAnimationsOf(context))
                      HeroVideo(
                        asset: isMobile
                            ? AppConstants.heroVideoMobileAsset
                            : AppConstants.heroVideoAsset,
                      ),
                    // Lifts the headline off the busy lower-left corner.
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomLeft,
                          end: const Alignment(0.5, -0.6),
                          colors: [
                            AppColors.white.withValues(alpha: 0.82),
                            AppColors.white.withValues(alpha: 0),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: left,
                bottom: 0,
                child: Semantics(
                  header: true,
                  child: Text(
                    CompanyContent.heroHeadline.toUpperCase(),
                    style: AppText.display(size: titleSize, height: 1.2),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: isMobile ? 32 : 90),
        ContentContainer(
          indented: true,
          child: Text.rich(
            const TextSpan(
              children: [
                TextSpan(
                  text: AppConstants.companyName,
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: ' ${CompanyContent.heroDescription}\n'),
                TextSpan(
                  text: 'Our mission: ',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: CompanyContent.missionInline),
              ],
            ),
            style: AppText.lead(context),
          ),
        ),
      ],
    );
  }
}
