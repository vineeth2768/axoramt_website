import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/arrow_link.dart';
import '../../../core/widgets/content_container.dart';

/// Wide photo from the rail to the right edge with a centred statement.
class CompanyBand extends StatelessWidget {
  const CompanyBand({super.key});

  @override
  Widget build(BuildContext context) {
    return RailInset(
      child: SizedBox(
        height: Responsive.isMobile(context) ? 460 : 600,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const AppNetworkImage(
              photoId: AppConstants.aboutPreviewAsset,
              semanticLabel: 'Construction professional on site',
            ),
            ColoredBox(color: AppColors.steelDeep.withValues(alpha: 0.45)),
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: Responsive.gutter(context)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Text(
                      'Your partner in heavy equipment',
                      textAlign: TextAlign.center,
                      style: AppText.display(
                        size: Responsive.headline(context),
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  ArrowLink(
                    label: 'Discover who we are',
                    color: AppColors.white,
                    onTap: () => context.goNamed(RouteNames.about),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
