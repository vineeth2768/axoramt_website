import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';

/// Oversized copper line of text drifting across the full width.
class ScrollingBanner extends StatefulWidget {
  const ScrollingBanner({super.key, required this.text});

  final String text;

  @override
  State<ScrollingBanner> createState() => _ScrollingBannerState();
}

class _ScrollingBannerState extends State<ScrollingBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 50),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size =
        Responsive.value<double>(context, mobile: 64, tablet: 110, desktop: 150);
    final style = AppText.display(size: size, color: AppColors.copper);
    return Semantics(
      label: widget.text,
      excludeSemantics: true,
      child: ClipRect(
        child: SizedBox(
          height: size * 1.5,
          child: OverflowBox(
            maxWidth: double.infinity,
            alignment: Alignment.centerLeft,
            // Four copies shifted by half their width loop seamlessly.
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) => FractionalTranslation(
                translation: Offset(-0.5 * _controller.value, 0),
                child: child,
              ),
              child: RepaintBoundary(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < 4; i++)
                      Padding(
                        padding: EdgeInsets.only(right: size * 0.6),
                        child: Text(
                          widget.text,
                          maxLines: 1,
                          softWrap: false,
                          style: style,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
