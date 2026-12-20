import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/hover_builder.dart';
import '../../data/demo_data/company_content.dart';

/// Icon + title + text items in a responsive grid (values, services,
/// reasons to choose us…).
class InfoItemGrid extends StatelessWidget {
  const InfoItemGrid({
    super.key,
    required this.items,
    this.onDark = false,
    this.maxColumns = 4,
    this.bordered = true,
  });

  final List<InfoItem> items;
  final bool onDark;
  final int maxColumns;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = math.min(
          maxColumns,
          width >= 1000 ? 4 : (width >= 640 ? 2 : 1),
        );
        const gap = 24.0;
        final itemWidth =
            ((width - gap * (columns - 1)) / columns).floorToDouble();
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final item in items)
              SizedBox(
                width: itemWidth,
                child: _InfoTile(item: item, onDark: onDark, bordered: bordered),
              ),
          ],
        );
      },
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.item,
    required this.onDark,
    required this.bordered,
  });

  final InfoItem item;
  final bool onDark;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: MouseCursor.defer,
      builder: (context, hovered) => AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.fromLTRB(0, 24, 16, 8),
        decoration: BoxDecoration(
          border: bordered
              ? Border(
                  top: BorderSide(
                    color: hovered
                        ? AppColors.copperBright
                        : (onDark
                            ? AppColors.textOnDarkMuted.withValues(alpha: 0.3)
                            : AppColors.border),
                    width: 2,
                  ),
                )
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              item.icon,
              size: 34,
              color: onDark ? AppColors.copperBright : AppColors.copper,
            ),
            const SizedBox(height: 18),
            Text(
              item.title.toUpperCase(),
              style: AppText.display(
                size: 24,
                height: 1.1,
                color: onDark ? AppColors.white : AppColors.text,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.description,
              style: AppText.body(
                size: 15.5,
                color: onDark ? AppColors.textOnDarkMuted : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
