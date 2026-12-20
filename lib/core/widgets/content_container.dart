import 'package:flutter/material.dart';

import '../utils/responsive.dart';

/// Centres content at the site's max width with responsive side gutters.
class ContentContainer extends StatelessWidget {
  const ContentContainer({
    super.key,
    required this.child,
    this.maxWidth = Responsive.contentMaxWidth,
    this.verticalPadding = 0,
  });

  final Widget child;
  final double maxWidth;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    final gutter = Responsive.gutter(context);
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth + gutter * 2),
        // Full available width (up to the max) so content aligns left
        // instead of shrink-wrapping and centring.
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: gutter,
              vertical: verticalPadding,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
