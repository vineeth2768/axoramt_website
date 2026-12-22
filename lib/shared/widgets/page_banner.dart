import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/content_container.dart';
import 'breadcrumbs.dart';

/// Top of every inner page: breadcrumbs and an oversized title on grey, then
/// an indented introduction and an optional wide photo.
class PageBanner extends StatelessWidget {
  const PageBanner({
    super.key,
    required this.breadcrumbs,
    required this.title,
    this.subtitle,
    this.photoId,
  });

  final List<BreadcrumbItem> breadcrumbs;
  final String title;
  final String? subtitle;
  final String? photoId;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final headline = Responsive.headline(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ColoredBox(
          color: AppColors.surfaceAlt,
          child: ContentContainer(
            verticalPadding: Responsive.sectionSpacing(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Breadcrumbs(items: breadcrumbs),
                SizedBox(height: isMobile ? 32 : 56),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Semantics(
                    header: true,
                    child: Text(
                      title.toUpperCase(),
                      style: AppText.display(
                        // Long product names step down a size.
                        size: title.length > 34 ? headline * 0.75 : headline,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (subtitle != null) ...[
          SizedBox(height: isMobile ? 48 : 90),
          ContentContainer(
            indented: true,
            child: Text(subtitle!, style: AppText.lead(context)),
          ),
        ],
        if (photoId != null) ...[
          SizedBox(height: isMobile ? 48 : 90),
          RailInset(
            child: SizedBox(
              height: isMobile ? 260 : 520,
              child: AppNetworkImage(photoId: photoId!, requestWidth: 2000),
            ),
          ),
        ],
      ],
    );
  }
}
