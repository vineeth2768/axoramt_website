import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/hover_builder.dart';
import '../../../data/demo_data/company_content.dart';

/// Numbered service row: "01  PRODUCT SUPPORT  description".
class ServiceRow extends StatelessWidget {
  const ServiceRow({super.key, required this.index, required this.item});

  final int index;
  final InfoItem item;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final number = Text(
      (index + 1).toString().padLeft(2, '0'),
      style: AppText.display(size: isMobile ? 36 : 48, color: AppColors.copper),
    );
    final title = Row(
      children: [
        Icon(item.icon, color: AppColors.steel, size: 28),
        const SizedBox(width: 14),
        Flexible(
          child: Text(
            item.title.toUpperCase(),
            style: AppText.display(size: isMobile ? 28 : 34, height: 1.05),
          ),
        ),
      ],
    );
    final description = Text(item.description, style: AppText.body(size: 17));

    return HoverBuilder(
      cursor: MouseCursor.defer,
      builder: (context, hovered) => AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsets.symmetric(
          vertical: isMobile ? 28 : 40,
          horizontal: hovered && !isMobile ? 24 : 0,
        ),
        decoration: BoxDecoration(
          color: hovered ? AppColors.surface : AppColors.white,
          border: const Border(top: BorderSide(color: AppColors.border)),
        ),
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  number,
                  const SizedBox(height: 12),
                  title,
                  const SizedBox(height: 12),
                  description,
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 110, child: number),
                  Expanded(flex: 4, child: title),
                  const SizedBox(width: 32),
                  Expanded(flex: 6, child: description),
                ],
              ),
      ),
    );
  }
}
