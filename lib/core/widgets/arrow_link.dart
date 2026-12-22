import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'hover_builder.dart';

/// Long thin arrow used for links and sliders.
class LongArrow extends StatelessWidget {
  const LongArrow({
    super.key,
    this.color = AppColors.copper,
    this.width = 32,
    this.reversed = false,
  });

  final Color color;
  final double width;
  final bool reversed;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: Size(width, width * 0.75),
        painter: _ArrowPainter(color, reversed),
      );
}

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter(this.color, this.reversed);

  final Color color;
  final bool reversed;

  @override
  void paint(Canvas canvas, Size size) {
    if (reversed) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    final y = size.height / 2;
    final tip = size.width - 1.5;
    final head = size.height * 0.42;
    canvas.drawPath(
      Path()
        ..moveTo(1.5, y)
        ..lineTo(tip, y)
        ..moveTo(tip - head, y - head)
        ..lineTo(tip, y)
        ..lineTo(tip - head, y + head),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.085
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_ArrowPainter old) =>
      old.color != color || old.reversed != reversed;
}

/// Arrow followed by an underlined uppercase label ("→ DISCOVER MORE").
/// With a null [onTap] it is purely visual, for use inside clickable cards.
class ArrowLink extends StatelessWidget {
  const ArrowLink({
    super.key,
    required this.label,
    required this.onTap,
    this.color = AppColors.copper,
    this.size = 18,
  });

  final String label;
  final VoidCallback? onTap;
  final Color color;
  final double size;

  Widget _content(bool hovered) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            LongArrow(color: color, width: size * 1.75),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: hovered ? 26 : 18,
            ),
            Flexible(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: color)),
                ),
                child: Text(
                  label.toUpperCase(),
                  style: AppText.label(
                    size: size,
                    color: color,
                    weight: FontWeight.w500,
                    letterSpacing: 0,
                  ).copyWith(height: 1.25),
                ),
              ),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    if (onTap == null) return ExcludeSemantics(child: _content(false));
    return Semantics(
      link: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: HoverBuilder(
        builder: (context, hovered) => GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: _content(hovered),
        ),
      ),
    );
  }
}
