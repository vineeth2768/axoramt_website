import 'package:flutter/material.dart';

import '../utils/responsive.dart';

/// Places content to the right of the page rail with responsive gutters.
class ContentContainer extends StatelessWidget {
  const ContentContainer({
    super.key,
    required this.child,
    this.maxWidth = Responsive.contentMaxWidth,
    this.verticalPadding = 0,
    this.indented = false,
  });

  final Widget child;
  final double maxWidth;
  final double verticalPadding;

  /// Indents running text below a headline on desktop.
  final bool indented;

  @override
  Widget build(BuildContext context) {
    final gutter = Responsive.gutter(context);
    final indent = indented ? Responsive.textIndent(context) : 0.0;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Responsive.contentLeft(context) + indent,
        verticalPadding,
        gutter,
        verticalPadding,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: indented ? 680 : maxWidth),
          // Full available width (up to the max) so content aligns left
          // instead of shrink-wrapping.
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    );
  }
}

/// Full-bleed block that starts at the rail line and runs to the right edge.
class RailInset extends StatelessWidget {
  const RailInset({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(left: Responsive.rail(context)),
        child: child,
      );
}
