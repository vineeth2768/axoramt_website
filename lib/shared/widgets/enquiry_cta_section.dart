import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/arrow_link.dart';
import '../../core/widgets/content_container.dart';
import '../../core/widgets/whatsapp_enquiry_button.dart';

/// Copper support band, reused across pages.
class EnquiryCtaSection extends StatelessWidget {
  const EnquiryCtaSection({
    super.key,
    this.title = 'Service and support',
    this.message =
        'Tell us what you are building. Our team will recommend the right '
            'equipment, send a quotation and support you with maintenance and '
            'spare parts for as long as you run it.',
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final headline = Responsive.headline(context);

    final heading = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 780),
      child: Text(
        title.toUpperCase(),
        style: AppText.display(
          size: title.length > 30 ? headline * 0.7 : headline,
          color: AppColors.white,
        ),
      ),
    );
    final link = ArrowLink(
      label: 'Need help?',
      color: AppColors.white,
      onTap: () => context.goNamed(RouteNames.contact),
    );
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Text(
            message,
            style: AppText.lead(context, color: AppColors.white),
          ),
        ),
        const SizedBox(height: 28),
        const WhatsAppEnquiryButton(
          label: 'Chat on WhatsApp',
          style: WhatsAppButtonStyle.dark,
        ),
      ],
    );

    return ColoredBox(
      color: AppColors.copper,
      child: ContentContainer(
        verticalPadding: Responsive.sectionSpacing(context),
        child: isDesktop
            ? Column(
                children: [
                  Row(
                    children: [
                      const Spacer(flex: 3),
                      Expanded(flex: 7, child: heading),
                    ],
                  ),
                  const SizedBox(height: 44),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: link,
                        ),
                      ),
                      Expanded(flex: 7, child: copy),
                    ],
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  heading,
                  const SizedBox(height: 28),
                  copy,
                  const SizedBox(height: 28),
                  link,
                ],
              ),
      ),
    );
  }
}
