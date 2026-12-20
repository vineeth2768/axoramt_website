import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'hover_builder.dart';

/// Uppercase text link with an arrow that slides on hover ("Explore →").
class ArrowLink extends StatelessWidget {
  const ArrowLink({
    super.key,
    required this.label,
    required this.onTap,
    this.color = AppColors.copper,
    this.size = 15,
  });

  final String label;
  final VoidCallback onTap;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: HoverBuilder(
        builder: (context, hovered) => GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label.toUpperCase(),
                  style: AppText.label(
                    size: size,
                    color: color,
                    letterSpacing: 1.8,
                  ),
                ),
                AnimatedPadding(
                  duration: const Duration(milliseconds: 180),
                  padding: EdgeInsets.only(left: hovered ? 14 : 8),
                  child: Icon(Icons.arrow_forward, size: size + 3, color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
