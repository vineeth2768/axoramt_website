import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/demo_data/company_content.dart';

/// Horizontal milestones on desktop, vertical list on smaller screens.
class HistoryTimeline extends StatelessWidget {
  const HistoryTimeline({super.key, required this.milestones});

  final List<Milestone> milestones;

  @override
  Widget build(BuildContext context) {
    if (Responsive.isDesktop(context)) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < milestones.length; i++)
            Expanded(
              child: _Milestone(
                milestone: milestones[i],
                isLast: i == milestones.length - 1,
                horizontal: true,
              ),
            ),
        ],
      );
    }
    return Column(
      children: [
        for (var i = 0; i < milestones.length; i++)
          _Milestone(
            milestone: milestones[i],
            isLast: i == milestones.length - 1,
            horizontal: false,
          ),
      ],
    );
  }
}

class _Milestone extends StatelessWidget {
  const _Milestone({
    required this.milestone,
    required this.isLast,
    required this.horizontal,
  });

  final Milestone milestone;
  final bool isLast;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final dot = Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: isLast ? AppColors.copper : AppColors.white,
        border: Border.all(color: AppColors.copper, width: 2),
      ),
    );
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          milestone.year,
          style: AppText.display(size: 34, color: AppColors.copper),
        ),
        const SizedBox(height: 6),
        Text(
          milestone.title.toUpperCase(),
          style: AppText.label(size: 16, weight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Text(milestone.description, style: AppText.body(size: 15)),
      ],
    );

    if (horizontal) {
      return Padding(
        padding: const EdgeInsets.only(right: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                dot,
                if (!isLast)
                  Expanded(
                    child: Container(height: 2, color: AppColors.border),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            text,
          ],
        ),
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              const SizedBox(height: 14),
              dot,
              if (!isLast)
                Expanded(child: Container(width: 2, color: AppColors.border)),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: text,
            ),
          ),
        ],
      ),
    );
  }
}
