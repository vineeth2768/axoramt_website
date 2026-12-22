import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';

/// Oversized bold headline with optional small label, intro and action.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    this.eyebrow,
    required this.title,
    this.subtitle,
    this.onDark = false,
    this.compact = false,
    this.trailing,
  });

  final String? eyebrow;
  final String title;
  final String? subtitle;
  final bool onDark;

  /// Smaller headline for use inside half-width columns.
  final bool compact;

  /// Optional action shown bottom-right on wide screens (e.g. "View all").
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final size = Responsive.headline(context);
    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (eyebrow != null) ...[
          Text(
            eyebrow!.toUpperCase(),
            style: AppText.eyebrow(
              color: onDark ? AppColors.white : AppColors.copper,
            ),
          ),
          const SizedBox(height: 18),
        ],
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: Semantics(
            header: true,
            child: Text(
              title.toUpperCase(),
              style: AppText.display(
                size: compact ? (size * 0.6).clamp(30.0, 46.0) : size,
                color: onDark ? AppColors.white : AppColors.steel,
              ),
            ),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 28),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(
              subtitle!,
              style: AppText.lead(
                context,
                color: onDark ? AppColors.white : AppColors.steel,
              ),
            ),
          ),
        ],
      ],
    );

    if (trailing == null) return header;
    if (Responsive.isMobile(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [header, const SizedBox(height: 24), trailing!],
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
