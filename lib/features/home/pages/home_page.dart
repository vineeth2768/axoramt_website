import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/layouts/page_scroll.dart';
import '../../../shared/widgets/enquiry_cta_section.dart';
import '../widgets/brand_feature_section.dart';
import '../widgets/company_band.dart';
import '../widgets/divisions_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/product_rows_section.dart';
import '../widgets/scrolling_banner.dart';
import '../widgets/services_slider_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final gap = Responsive.sectionSpacing(context);
    return PageScroll(
      children: [
        const HeroSection(),
        SectionGap(gap),
        const ProductRowsSection(),
        SectionGap(gap),
        const BrandFeatureSection(),
        SectionGap(gap * 0.8),
        const ScrollingBanner(text: 'AXORA, machinery that moves industry'),
        SectionGap(gap * 0.8),
        const CompanyBand(),
        SectionGap(gap),
        const DivisionsSection(),
        const EnquiryCtaSection(),
        const ServicesSliderSection(),
      ],
    );
  }
}
