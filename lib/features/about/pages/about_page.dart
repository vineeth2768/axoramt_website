import 'package:flutter/material.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/image_urls.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/demo_data/company_content.dart';
import '../../../shared/layouts/page_scroll.dart';
import '../../../shared/widgets/breadcrumbs.dart';
import '../../../shared/widgets/enquiry_cta_section.dart';
import '../../../shared/widgets/info_item_grid.dart';
import '../../../shared/widgets/page_banner.dart';
import '../../home/widgets/why_choose_us_section.dart';
import '../widgets/history_timeline.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final gap = Responsive.sectionSpacing(context);
    return PageScroll(
      children: [
        const PageBanner(
          breadcrumbs: [
            BreadcrumbItem('Home', RoutePaths.home),
            BreadcrumbItem('About Us'),
          ],
          photoId: ImageUrls.heroAbout,
          title: 'Together we keep industry moving',
          subtitle: 'Machinery, expertise and support for construction and '
              'industrial customers.',
        ),
        SectionGap(gap),
        const ContentContainer(child: _Introduction()),
        SectionGap(gap * 0.6),
        const ContentContainer(child: StatsRow()),
        SectionGap(gap),
        const RailInset(child: _MissionVisionBand()),
        SectionGap(gap),
        const ContentContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                eyebrow: 'Our history',
                title: 'A story of steady growth',
              ),
              SizedBox(height: 56),
              HistoryTimeline(milestones: CompanyContent.history),
            ],
          ),
        ),
        SectionGap(gap),
        ColoredBox(
          color: AppColors.surface,
          child: ContentContainer(
            verticalPadding: gap,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  eyebrow: 'Core values',
                  title: 'What we stand for',
                ),
                SizedBox(height: 48),
                InfoItemGrid(items: CompanyContent.coreValues),
              ],
            ),
          ),
        ),
        SectionGap(gap),
        const ContentContainer(child: _Strengths()),
        SectionGap(gap),
        const WhyChooseUsSection(),
        const RailInset(child: _Gallery()),
        const EnquiryCtaSection(),
      ],
    );
  }
}

class _Introduction extends StatelessWidget {
  const _Introduction();

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'Who we are',
          title: 'Industrial equipment, expertly supplied',
          compact: true,
        ),
        const SizedBox(height: 24),
        Text(
          CompanyContent.aboutIntro,
          style: AppText.body(size: 18, color: AppColors.text),
        ),
        const SizedBox(height: 16),
        Text(CompanyContent.aboutLong, style: AppText.body()),
      ],
    );
    const image = AspectRatio(
      aspectRatio: 4 / 3,
      child: AppNetworkImage(
        photoId: ImageUrls.aboutSite,
        requestWidth: 1400,
        semanticLabel: 'Construction team on site',
      ),
    );
    if (!isDesktop) {
      return Column(children: [text, const SizedBox(height: 40), image]);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: text),
        const SizedBox(width: 72),
        const Expanded(child: image),
      ],
    );
  }
}

class _MissionVisionBand extends StatelessWidget {
  const _MissionVisionBand();

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    const mission = _BigStatement(
      label: 'Our mission',
      text: CompanyContent.mission,
      color: AppColors.steel,
    );
    const vision = _BigStatement(
      label: 'Our vision',
      text: CompanyContent.vision,
      color: AppColors.copper,
    );
    if (isMobile) return const Column(children: [mission, vision]);
    return const IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: mission),
          Expanded(child: vision),
        ],
      ),
    );
  }
}

class _BigStatement extends StatelessWidget {
  const _BigStatement({
    required this.label,
    required this.text,
    required this.color,
  });

  final String label;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final pad =
        Responsive.value<double>(context, mobile: 32, tablet: 48, desktop: 80);
    return Container(
      color: color,
      padding: EdgeInsets.all(pad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: AppText.eyebrow(color: AppColors.white),
          ),
          const SizedBox(height: 20),
          Text(
            text,
            style: AppText.display(
              size: Responsive.value<double>(
                context,
                mobile: 22,
                tablet: 24,
                desktop: 28,
              ),
              color: AppColors.white,
              weight: FontWeight.w600,
              height: 1.4,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}

class _Strengths extends StatelessWidget {
  const _Strengths();

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    const image = AspectRatio(
      aspectRatio: 1,
      child: AppNetworkImage(
        photoId: ImageUrls.aboutWorkshop,
        requestWidth: 1200,
        semanticLabel: 'Industrial workshop',
      ),
    );
    const text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          eyebrow: 'Company strengths',
          title: 'Ready when you are',
          compact: true,
          subtitle: 'Stock, people and logistics working together so your '
              'equipment arrives on time and keeps working.',
        ),
        SizedBox(height: 40),
        InfoItemGrid(items: CompanyContent.strengths, maxColumns: 1),
      ],
    );
    if (!isDesktop) {
      return const Column(children: [text, SizedBox(height: 40), image]);
    }
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 5, child: image),
        SizedBox(width: 72),
        Expanded(flex: 6, child: text),
      ],
    );
  }
}

class _Gallery extends StatelessWidget {
  const _Gallery();

  static const _photos = [
    'assets/images/gallery_1.jpg',
    'assets/images/gallery_2.jpg',
    'assets/images/gallery_3.jpg',
    'assets/images/gallery_4.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final tiles = [
      for (final id in _photos)
        AspectRatio(
          aspectRatio: 1,
          child: AppNetworkImage(photoId: id, requestWidth: 800),
        ),
    ];
    if (isMobile) {
      return Column(
        children: [
          Row(children: [
            Expanded(child: tiles[0]),
            const SizedBox(width: 4),
            Expanded(child: tiles[1]),
          ]),
          const SizedBox(height: 4),
          Row(children: [
            Expanded(child: tiles[2]),
            const SizedBox(width: 4),
            Expanded(child: tiles[3]),
          ]),
        ],
      );
    }
    return Row(
      children: [
        for (var i = 0; i < tiles.length; i++) ...[
          if (i > 0) const SizedBox(width: 4),
          Expanded(child: tiles[i]),
        ],
      ],
    );
  }
}
