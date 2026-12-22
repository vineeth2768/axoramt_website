import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/hover_builder.dart';

class BreadcrumbItem {
  const BreadcrumbItem(this.label, [this.path]);

  final String label;

  /// Null for the current (last) page.
  final String? path;
}

/// "Home / Products / Concrete Machinery / Transit Mixer" bar.
class Breadcrumbs extends StatelessWidget {
  const Breadcrumbs({super.key, required this.items});

  final List<BreadcrumbItem> items;

  @override
  Widget build(BuildContext context) {
    return Semantics(
          label: 'Breadcrumb',
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 4,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: AppColors.steel,
                ),
              ),
            _Crumb(item: items[i], isLast: i == items.length - 1),
          ],
        ],
      ),
    );
  }
}

class _Crumb extends StatelessWidget {
  const _Crumb({required this.item, required this.isLast});

  final BreadcrumbItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final path = item.path;
    if (isLast || path == null) {
      return Text(
        item.label.toUpperCase(),
        style: AppText.label(size: 13, color: AppColors.steel, weight: FontWeight.w500),
      );
    }
    return Semantics(
      link: true,
      child: HoverBuilder(
        builder: (context, hovered) => GestureDetector(
          onTap: () => context.go(path),
          child: Text(
            item.label.toUpperCase(),
            style: AppText.label(
              size: 13,
              weight: FontWeight.w400,
              color: hovered ? AppColors.copper : AppColors.steel,
            ),
          ),
        ),
      ),
    );
  }
}
