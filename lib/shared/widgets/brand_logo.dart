import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routes/route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

/// Full-colour logo for light backgrounds; taps go home.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.height = 48});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: '${AppConstants.companyName} – home',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => context.goNamed(RouteNames.home),
          child: Image.asset(
            AppConstants.logoAsset,
            height: height,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.medium,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
  }
}

/// Logo for dark backgrounds: the gear mark plus a typeset wordmark in the
/// logo's colours (the original wordmark is graphite and would disappear).
class BrandLogoOnDark extends StatelessWidget {
  const BrandLogoOnDark({super.key, this.markHeight = 56});

  final double markHeight;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppConstants.companyName,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            AppConstants.logoMarkAsset,
            height: markHeight,
            excludeFromSemantics: true,
          ),
          SizedBox(width: markHeight * 0.2),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppConstants.brandShort,
                style: AppText.display(
                  size: markHeight * 0.52,
                  color: AppColors.white,
                  weight: FontWeight.w800,
                  letterSpacing: 1,
                  height: 1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                AppConstants.tagline.toUpperCase(),
                style: AppText.label(
                  size: markHeight * 0.19,
                  color: AppColors.copperLight,
                  weight: FontWeight.w700,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
