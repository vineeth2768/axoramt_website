import 'package:flutter/material.dart';

import '../../data/models/product.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class AvailabilityBadge extends StatelessWidget {
  const AvailabilityBadge({super.key, required this.availability});

  final Availability availability;

  Color get _color {
    switch (availability) {
      case Availability.inStock:
        return AppColors.success;
      case Availability.onOrder:
        return AppColors.warning;
      case Availability.outOfStock:
        return AppColors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: _color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          availability.label,
          style: AppText.label(size: 14, color: _color, letterSpacing: 0.6),
        ),
      ],
    );
  }
}
