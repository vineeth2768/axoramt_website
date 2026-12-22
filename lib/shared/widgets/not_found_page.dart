import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/image_urls.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/content_container.dart';
import '../layouts/page_scroll.dart';

/// 404 page – also reused for unknown product and category ids.
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({
    super.key,
    this.title = 'Page not found',
    this.message =
        'The page you are looking for has moved or does not exist. Let’s get '
            'you back on track.',
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return PageScroll(
      children: [
        SizedBox(
          height: Responsive.value<double>(
            context,
            mobile: 520,
            tablet: 560,
            desktop: 620,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              const RailInset(
                child: AppNetworkImage(photoId: ImageUrls.notFound, requestWidth: 2000),
              ),
              RailInset(
                child: ColoredBox(
                  color: AppColors.steelDeep.withValues(alpha: 0.82),
                ),
              ),
              ContentContainer(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '404',
                      style: AppText.display(
                        size: Responsive.value<double>(
                          context,
                          mobile: 96,
                          tablet: 140,
                          desktop: 180,
                        ),
                        color: AppColors.copperLight,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title.toUpperCase(),
                      style: AppText.display(size: 32, color: AppColors.white),
                    ),
                    const SizedBox(height: 16),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Text(
                        message,
                        style: AppText.body(
                          size: 17,
                          color: AppColors.textOnDark,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Wrap(
                      spacing: 16,
                      runSpacing: 12,
                      children: [
                        ElevatedButton(
                          onPressed: () => context.goNamed(RouteNames.home),
                          child: const Text('BACK TO HOME'),
                        ),
                        OutlinedButton(
                          onPressed: () => context.goNamed(RouteNames.products),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.white,
                            side: const BorderSide(
                              color: AppColors.white,
                              width: 1.5,
                            ),
                          ),
                          child: const Text('VIEW PRODUCTS'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
