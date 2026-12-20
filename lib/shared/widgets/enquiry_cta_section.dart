import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/image_urls.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/content_container.dart';
import '../../core/widgets/whatsapp_enquiry_button.dart';

/// Strong closing call-to-action band, reused across pages.
class EnquiryCtaSection extends StatelessWidget {
  const EnquiryCtaSection({
    super.key,
    this.title = 'Need the right machine for your next project?',
    this.message =
        'Tell us what you are building. Our team will recommend the right '
            'equipment and send a quotation – usually the same day.',
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final titleSize =
        Responsive.value<double>(context, mobile: 38, tablet: 52, desktop: 64);

    return Stack(
      children: [
        const Positioned.fill(
          child: AppNetworkImage(
            photoId: ImageUrls.enquiryBackground,
            requestWidth: 2000,
          ),
        ),
        Positioned.fill(
          child: ColoredBox(
            color: AppColors.steelDeep.withValues(alpha: 0.86),
          ),
        ),
        ContentContainer(
          verticalPadding:
              Responsive.value<double>(context, mobile: 72, tablet: 96, desktop: 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CUSTOMER ENQUIRY',
                style: AppText.eyebrow(color: AppColors.copperBright),
              ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Text(
                  title.toUpperCase(),
                  style: AppText.display(size: titleSize, color: AppColors.white),
                ),
              ),
              const SizedBox(height: 20),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Text(
                  message,
                  style: AppText.body(size: 17, color: AppColors.textOnDark),
                ),
              ),
              const SizedBox(height: 36),
              Wrap(
                spacing: 16,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: isMobile ? double.infinity : null,
                    child: const WhatsAppEnquiryButton(label: 'Chat on WhatsApp'),
                  ),
                  SizedBox(
                    width: isMobile ? double.infinity : null,
                    child: OutlinedButton(
                      onPressed: () => context.goNamed(RouteNames.contact),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.white,
                        side: const BorderSide(color: AppColors.white, width: 1.5),
                      ),
                      child: const Text('SEND AN ENQUIRY'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
