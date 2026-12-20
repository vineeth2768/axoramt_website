import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';

/// Eyebrow + bold uppercase title + optional intro, IMER-style.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.onDark = false,
    this.centered = false,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final bool onDark;
  final bool centered;

  /// Optional action shown to the right on wide screens (e.g. "View all").
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final titleSize =
        Responsive.value<double>(context, mobile: 38, tablet: 50, desktop: 60);
    final align = centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;

    final header = Column(
      crossAxisAlignment: align,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 28, height: 2, color: AppColors.copperBright),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                eyebrow.toUpperCase(),
                style: AppText.eyebrow(
                  color: onDark ? AppColors.copperBright : AppColors.copper,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          title.toUpperCase(),
          textAlign: textAlign,
          style: AppText.display(
            size: titleSize,
            color: onDark ? AppColors.white : AppColors.text,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(
              subtitle!,
              textAlign: textAlign,
              style: AppText.body(
                size: 17,
                color: onDark ? AppColors.textOnDarkMuted : AppColors.textMuted,
              ),
            ),
          ),
        ],
      ],
    );

    if (trailing == null || Responsive.isMobile(context)) {
      return Column(
        crossAxisAlignment: align,
        children: [
          header,
          if (trailing != null) ...[const SizedBox(height: 20), trailing!],
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: header),
        const SizedBox(width: 24),
        trailing!,
      ],
    );
  }
}
