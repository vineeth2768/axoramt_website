import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routes/route_names.dart';
import '../../../core/services/link_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/image_urls.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/hover_builder.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/whatsapp_enquiry_button.dart';
import '../../../shared/layouts/page_scroll.dart';
import '../../../shared/widgets/breadcrumbs.dart';
import '../../../shared/widgets/page_banner.dart';
import '../widgets/contact_form.dart';
import '../widgets/map_placeholder.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final gap = Responsive.sectionSpacing(context);
    final isDesktop = Responsive.isDesktop(context);

    const info = _ContactInfo();
    const form = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          eyebrow: 'Send an enquiry',
          title: 'How can we help?',
        ),
        SizedBox(height: 36),
        ContactForm(),
      ],
    );

    return PageScroll(
      children: [
        const PageBanner(
          photoId: ImageUrls.heroContact,
          eyebrow: 'Contact',
          title: 'Let’s talk machinery',
          subtitle: 'Quotations, product questions, service and spare parts – '
              'our team is ready to help.',
        ),
        const Breadcrumbs(
          items: [
            BreadcrumbItem('Home', RoutePaths.home),
            BreadcrumbItem('Contact'),
          ],
        ),
        SectionGap(gap * 0.75),
        ContentContainer(
          child: isDesktop
              ? const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 4, child: info),
                    SizedBox(width: 72),
                    Expanded(flex: 6, child: form),
                  ],
                )
              : const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [form, SizedBox(height: 64), info],
                ),
        ),
        SectionGap(gap),
        const MapPlaceholder(),
      ],
    );
  }
}

class _ContactInfo extends StatelessWidget {
  const _ContactInfo();

  @override
  Widget build(BuildContext context) {
    final links = context.read<LinkService>();
    return Container(
      color: AppColors.steelDark,
      padding: const EdgeInsets.all(36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CONTACT INFORMATION',
            style: AppText.eyebrow(color: AppColors.copperBright),
          ),
          const SizedBox(height: 12),
          Text(
            AppConstants.companyName.toUpperCase(),
            style: AppText.display(size: 30, color: AppColors.white, height: 1.1),
          ),
          const SizedBox(height: 28),
          _InfoLine(
            icon: Icons.phone_outlined,
            label: 'Phone',
            value: AppConstants.phoneDisplay,
            onTap: links.callPhone,
          ),
          _InfoLine(
            icon: Icons.mail_outline,
            label: 'Email',
            value: AppConstants.email,
            onTap: () => links.sendEmail(subject: 'Enquiry from website'),
          ),
          _InfoLine(
            icon: Icons.location_on_outlined,
            label: 'Address',
            value: '${AppConstants.addressLine1}\n${AppConstants.addressLine2}',
            onTap: links.openMap,
          ),
          const _InfoLine(
            icon: Icons.schedule_outlined,
            label: 'Working hours',
            value: AppConstants.workingHours,
          ),
          const SizedBox(height: 28),
          Text(
            'Fastest response',
            style: AppText.label(color: AppColors.textOnDark, size: 16),
          ),
          const SizedBox(height: 6),
          Text(
            'Message us on WhatsApp – we usually reply within working hours.',
            style: AppText.body(size: 14.5, color: AppColors.textOnDarkMuted),
          ),
          const SizedBox(height: 18),
          const WhatsAppEnquiryButton(expand: true),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
      builder: (context, hovered) => GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                color: hovered && onTap != null
                    ? AppColors.copper
                    : AppColors.steel,
                child: Icon(icon, color: AppColors.white, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label.toUpperCase(),
                      style: AppText.label(
                        size: 13,
                        color: AppColors.textOnDarkMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style: AppText.body(
                        size: 16,
                        height: 1.45,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
