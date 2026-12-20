import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/layouts/page_scroll.dart';
import '../../../shared/widgets/enquiry_cta_section.dart';
import '../widgets/about_preview_section.dart';
import '../widgets/divisions_section.dart';
import '../widgets/featured_products_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/why_choose_us_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final gap = Responsive.sectionSpacing(context);
    return PageScroll(
      children: [
        const HeroSection(),
        SectionGap(gap),
        const DivisionsSection(),
        SectionGap(gap),
        const FeaturedProductsSection(),
        SectionGap(gap),
        const AboutPreviewSection(),
        SectionGap(gap),
        const WhyChooseUsSection(),
        const EnquiryCtaSection(),
      ],
    );
  }
}
