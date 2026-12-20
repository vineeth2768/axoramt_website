import 'package:flutter/material.dart';

import '../widgets/site_footer.dart';

/// Scrollable page body that always ends with the site footer.
class PageScroll extends StatelessWidget {
  const PageScroll({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [...children, const SiteFooter()],
    );
  }
}

/// Vertical gap between page sections.
class SectionGap extends StatelessWidget {
  const SectionGap(this.height, {super.key});

  final double height;

  @override
  Widget build(BuildContext context) => SizedBox(height: height);
}
