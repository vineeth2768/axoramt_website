import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../providers/category_provider.dart';
import '../../categories/widgets/category_tile.dart';

/// "Our divisions": square photo cards on a grey band.
class DivisionsSection extends StatelessWidget {
  const DivisionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoryProvider>();
    final divisions = provider.majorDivisions;

    return ColoredBox(
      color: AppColors.surfaceAlt,
      child: ContentContainer(
        verticalPadding: Responsive.sectionSpacing(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Our\ndivisions'),
            const SizedBox(height: 32),
            Text(
              '${AppConstants.brandShort} is structured in ${divisions.length} '
              'product divisions.',
              style: AppText.lead(context),
            ),
            const SizedBox(height: 48),
            if (provider.isLoading)
              const LoadingView(height: 360)
            else
              CategoryTileGrid(categories: divisions),
          ],
        ),
      ),
    );
  }
}
