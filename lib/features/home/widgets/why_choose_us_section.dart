import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/demo_data/company_content.dart';
import '../../../shared/widgets/info_item_grid.dart';

/// Dark band: key figures + four reasons to choose AXORA.
class WhyChooseUsSection extends StatelessWidget {
  const WhyChooseUsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.steelDark,
      child: ContentContainer(
        verticalPadding: Responsive.sectionSpacing(context),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              eyebrow: 'Why choose us',
              title: 'Built on quality, backed by service',
              subtitle:
                  'We do more than sell machines. We help you choose well, '
                  'keep them running and get the most from every hour of '
                  'operation.',
              onDark: true,
            ),
            SizedBox(height: 56),
            StatsRow(),
            SizedBox(height: 56),
            InfoItemGrid(items: CompanyContent.whyChooseUs, onDark: true),
          ],
        ),
      ),
    );
  }
}

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    const stats = CompanyContent.stats;
    final columns = Responsive.isMobile(context) ? 2 : 4;
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth =
            ((constraints.maxWidth - (columns - 1)) / columns).floorToDouble();
        return Wrap(
          spacing: 1,
          runSpacing: 1,
          children: [
            for (final s in stats)
              Container(
                width: itemWidth,
                constraints: const BoxConstraints(minHeight: 150),
                color: AppColors.steel,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 28,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.value,
                      style: AppText.display(
                        size: Responsive.isMobile(context) ? 44 : 60,
                        color: AppColors.copperBright,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      s.label.toUpperCase(),
                      style: AppText.label(
                        size: 13.5,
                        color: AppColors.textOnDark,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
