import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'arrow_link.dart';

/// Scroll state shared by a horizontal card row and its arrow buttons.
class CardSliderController extends ScrollController {
  void step(int direction, double extent) {
    if (!hasClients) return;
    final target = (offset + direction * extent)
        .clamp(position.minScrollExtent, position.maxScrollExtent);
    animateTo(
      target,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }
}

/// Previous / next arrows. An arrow fades when there is nothing further in
/// its direction; both disappear when every card already fits.
class SliderArrows extends StatefulWidget {
  const SliderArrows({
    super.key,
    required this.controller,
    required this.step,
    this.color = AppColors.white,
  });

  final CardSliderController controller;

  /// Distance of one step: card width plus gap.
  final double step;
  final Color color;

  @override
  State<SliderArrows> createState() => _SliderArrowsState();
}

class _SliderArrowsState extends State<SliderArrows> {
  @override
  void initState() {
    super.initState();
    // The row's extents are only known once it has been laid out.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
  }

  Widget _arrow(int direction, bool enabled) => IconButton(
        tooltip: direction < 0 ? 'Previous' : 'Next',
        onPressed: enabled
            ? () => widget.controller.step(direction, widget.step)
            : null,
        icon: LongArrow(
          width: 36,
          reversed: direction < 0,
          color: widget.color.withValues(alpha: enabled ? 1 : 0.5),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final c = widget.controller;
        final ready = c.hasClients && c.position.hasContentDimensions;
        if (!ready || c.position.maxScrollExtent <= 0) {
          return const SizedBox(height: 40);
        }
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _arrow(-1, c.offset > 1),
            _arrow(1, c.offset < c.position.maxScrollExtent - 1),
          ],
        );
      },
    );
  }
}
