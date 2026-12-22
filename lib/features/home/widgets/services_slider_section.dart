import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/image_urls.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/arrow_link.dart';
import '../../../core/widgets/card_slider.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/photo_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/demo_data/company_content.dart';

/// Horizontal row of service cards that runs off the right edge.
class ServicesSliderSection extends StatefulWidget {
  const ServicesSliderSection({super.key});

  @override
  State<ServicesSliderSection> createState() => _ServicesSliderSectionState();
}

class _ServicesSliderSectionState extends State<ServicesSliderSection> {
  static const _gap = 30.0;

  final _controller = CardSliderController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    void open() => context.goNamed(RouteNames.services);
    final isMobile = Responsive.isMobile(context);
    final cardWidth = isMobile ? 290.0 : 414.0;
    const services = CompanyContent.services;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: Responsive.sectionSpacing(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ContentContainer(
            child: SectionHeader(
              title: 'Services that keep you working',
              trailing: ArrowLink(label: 'See all', onTap: open),
            ),
          ),
          SizedBox(height: isMobile ? 32 : 60),
          SizedBox(
            height: 400,
            child: ListView.separated(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(
                left: Responsive.contentLeft(context),
                right: Responsive.gutter(context),
              ),
              itemCount: services.length,
              separatorBuilder: (_, __) => const SizedBox(width: _gap),
              itemBuilder: (context, i) => SizedBox(
                width: cardWidth,
                child: PhotoCard(
                  photoId: ImageUrls.servicePhotos[i],
                  label: 'Service ${(i + 1).toString().padLeft(2, '0')}',
                  title: services[i].title,
                  description: services[i].description,
                  padding: isMobile ? 28 : 46,
                  onTap: open,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          ContentContainer(
            child: Align(
              alignment: Alignment.centerRight,
              child: SliderArrows(
                controller: _controller,
                step: cardWidth + _gap,
                color: AppColors.copper,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
