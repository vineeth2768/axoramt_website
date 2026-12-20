import 'package:flutter/material.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/image_urls.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/whatsapp_enquiry_button.dart';
import '../../../data/demo_data/company_content.dart';
import '../../../shared/layouts/page_scroll.dart';
import '../../../shared/widgets/breadcrumbs.dart';
import '../../../shared/widgets/enquiry_cta_section.dart';
import '../../../shared/widgets/page_banner.dart';
import '../widgets/service_row.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final gap = Responsive.sectionSpacing(context);
    return PageScroll(
      children: [
        const PageBanner(
          photoId: ImageUrls.heroServices,
          eyebrow: 'Our services',
          title: 'Support for the full machine life cycle',
          subtitle: 'Consultation, maintenance, technical assistance, spare '
              'parts and customer support – all from one team.',
        ),
        const Breadcrumbs(
          items: [
            BreadcrumbItem('Home', RoutePaths.home),
            BreadcrumbItem('Our Services'),
          ],
        ),
        SectionGap(gap),
        ContentContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                eyebrow: 'What we do',
                title: 'Services that keep you working',
                subtitle: 'Buying a machine is the start of the relationship. '
                    'Our service team helps you get maximum uptime and the '
                    'lowest cost per operating hour.',
              ),
              const SizedBox(height: 56),
              for (var i = 0; i < CompanyContent.services.length; i++)
                ServiceRow(index: i, item: CompanyContent.services[i]),
              Container(height: 1, color: AppColors.border),
            ],
          ),
        ),
        SectionGap(gap),
        const _SparePartsBand(),
        SectionGap(gap),
        const ContentContainer(child: _ProcessSteps()),
        SectionGap(gap),
        const EnquiryCtaSection(
          title: 'Need service or spare parts?',
          message: 'Send us the machine model and serial number on WhatsApp '
              'and our service desk will get back to you quickly.',
        ),
      ],
    );
  }
}

class _SparePartsBand extends StatelessWidget {
  const _SparePartsBand();

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final pad =
        Responsive.value<double>(context, mobile: 32, tablet: 56, desktop: 88);
    final text = Padding(
      padding: EdgeInsets.all(pad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'GENUINE SPARE PARTS',
            style: AppText.eyebrow(color: AppColors.copperBright),
          ),
          const SizedBox(height: 16),
          Text(
            'THE RIGHT PART, FIRST TIME',
            style: AppText.display(
              size: Responsive.value<double>(
                context,
                mobile: 38,
                tablet: 48,
                desktop: 56,
              ),
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Filters, hydraulic components, wear parts, undercarriage, '
            'electrical parts and consumables – identified from your machine '
            'details and dispatched fast to keep downtime to a minimum.',
            style: AppText.body(size: 17, color: AppColors.textOnDark),
          ),
          const SizedBox(height: 32),
          const WhatsAppEnquiryButton(label: 'Request a part'),
        ],
      ),
    );
    const image = AppNetworkImage(
      photoId: ImageUrls.servicesParts,
      requestWidth: 1400,
      semanticLabel: 'Industrial machinery workshop',
    );
    return ColoredBox(
      color: AppColors.steelDark,
      child: isDesktop
          // Image fills the right half at whatever height the text needs.
          // (No IntrinsicHeight: network images have no intrinsic size.)
          ? Stack(
              children: [
                const Positioned.fill(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: FractionallySizedBox(
                      widthFactor: 0.5,
                      heightFactor: 1,
                      child: image,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(child: text),
                    const Expanded(child: SizedBox(height: 560)),
                  ],
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AspectRatio(aspectRatio: 16 / 10, child: image),
                text,
              ],
            ),
    );
  }
}

class _ProcessSteps extends StatelessWidget {
  const _ProcessSteps();

  static const _steps = [
    ('Consult', 'We understand your application, site and budget.'),
    ('Supply', 'We source, prepare and deliver the right machine.'),
    ('Commission', 'We set up, test and familiarise your operators.'),
    ('Maintain', 'We service, repair and supply parts for years to come.'),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final cards = [
      for (var i = 0; i < _steps.length; i++)
        Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'STEP ${i + 1}',
                style: AppText.eyebrow(),
              ),
              const SizedBox(height: 12),
              Text(
                _steps[i].$1.toUpperCase(),
                style: AppText.display(size: 30),
              ),
              const SizedBox(height: 10),
              Text(_steps[i].$2, style: AppText.body(size: 15.5)),
            ],
          ),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'How we work',
          title: 'From first call to long-term care',
        ),
        const SizedBox(height: 48),
        if (isMobile)
          Column(
            children: [
              for (final c in cards) ...[c, const SizedBox(height: 12)],
            ],
          )
        else
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < cards.length; i++) ...[
                  if (i > 0) const SizedBox(width: 16),
                  Expanded(child: cards[i]),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
