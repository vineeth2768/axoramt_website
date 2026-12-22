import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/arrow_link.dart';
import '../../../core/widgets/content_container.dart';

/// Spotlight on the ZENTOR machine brand: product photo beside a copper block.
class BrandFeatureSection extends StatelessWidget {
  const BrandFeatureSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    const image = ColoredBox(
      color: AppColors.white,
      child: AppNetworkImage(
        photoId: 'assets/images/products/zentor_concrete_mixer.jpg',
        fit: BoxFit.contain,
        semanticLabel: 'ZENTOR portable concrete mixer',
      ),
    );
    final text = Container(
      color: AppColors.copper,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 28 : 72,
        vertical: isMobile ? 40 : 76,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'ZENTOR',
            style: AppText.display(size: 25, color: AppColors.white)
                .copyWith(fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 18),
          Text(
            'Built for performance.',
            style: AppText.lead(context, color: AppColors.white)
                .copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Text(
            'Our ZENTOR range covers bar and stirrup benders, portable '
            'concrete mixers and vibratory plate compactors – engineered for '
            'heavy-duty site operation and clean, simple operator control.',
            style: AppText.lead(context, color: AppColors.white),
          ),
          const SizedBox(height: 24),
          ArrowLink(
            label: 'Discover more',
            color: AppColors.white,
            onTap: () => context.goNamed(RouteNames.products),
          ),
        ],
      ),
    );

    return ContentContainer(
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AspectRatio(aspectRatio: 1.1, child: image),
                text,
              ],
            )
          : ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Stack(
                children: [
                  const Positioned.fill(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: 0.4,
                        heightFactor: 1,
                        child: image,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      const Spacer(flex: 2),
                      Expanded(flex: 3, child: text),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
