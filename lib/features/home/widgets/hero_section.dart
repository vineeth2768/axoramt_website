import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/content_container.dart';
import '../../../data/demo_data/company_content.dart';
import 'hero_video.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final isMobile = Responsive.isMobile(context);
    final height = (screen.height - 88).clamp(isMobile ? 600.0 : 620.0, 900.0);
    final headlineSize =
        Responsive.value<double>(context, mobile: 44, tablet: 64, desktop: 80);

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const AppNetworkImage(
            photoId: AppConstants.heroPosterAsset,
            semanticLabel: 'Tower cranes working on a construction site',
          ),
          // The poster above stays visible until the video starts, and for
          // visitors who ask their system for reduced motion.
          if (!MediaQuery.disableAnimationsOf(context))
            HeroVideo(
              asset: isMobile
                  ? AppConstants.heroVideoMobileAsset
                  : AppConstants.heroVideoAsset,
            ),
          // Professional overlay: dark on the text side, lighter on the image.
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: isMobile ? Alignment.bottomCenter : Alignment.centerLeft,
                end: isMobile ? Alignment.topCenter : Alignment.centerRight,
                colors: [
                  AppColors.steelDeep.withValues(alpha: 0.92),
                  AppColors.steelDeep.withValues(alpha: 0.62),
                  AppColors.steelDeep.withValues(alpha: 0.18),
                ],
                stops: const [0, 0.5, 1],
              ),
            ),
          ),
          ContentContainer(
            child: _FadeIn(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(width: 40, height: 2, color: AppColors.copperBright),
                      const SizedBox(width: 14),
                      Flexible(
                        child: Text(
                          AppConstants.companyName.toUpperCase(),
                          style: AppText.eyebrow(
                            color: AppColors.copperBright,
                            size: isMobile ? 13 : 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    CompanyContent.heroHeadline.toUpperCase(),
                    style: AppText.display(
                      size: headlineSize,
                      color: AppColors.white,
                      weight: FontWeight.w800,
                      height: 0.9,
                    ),
                  ),
                  const SizedBox(height: 28),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Text(
                      CompanyContent.heroDescription,
                      style: AppText.body(
                        size: isMobile ? 16 : 18,
                        color: AppColors.textOnDark,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Wrap(
                    spacing: 16,
                    runSpacing: 12,
                    children: [
                      ElevatedButton(
                        onPressed: () => context.goNamed(RouteNames.products),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('EXPLORE PRODUCTS'),
                            SizedBox(width: 10),
                            Icon(Icons.arrow_forward, size: 18),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () => context.goNamed(RouteNames.contact),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.white,
                          side: const BorderSide(
                            color: AppColors.white,
                            width: 1.5,
                          ),
                        ),
                        child: const Text('CONTACT US'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One-time entrance animation (fade + rise).
class _FadeIn extends StatelessWidget {
  const _FadeIn({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - t)),
          child: child,
        ),
      ),
    );
  }
}
