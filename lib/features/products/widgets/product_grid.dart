import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/responsive.dart';
import '../../../data/models/category.dart';
import '../../../data/models/product.dart';
import '../../../providers/category_provider.dart';
import 'product_card.dart';

/// Responsive grid of equal-height product cards.
/// Desktop 3–4 columns, tablet 2–3, mobile 1–2 – based on available width,
/// so it also adapts inside narrower containers.
class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key, required this.products, this.maxColumns = 4});

  final List<Product> products;
  final int maxColumns;

  @override
  Widget build(BuildContext context) {
    // Rebuild only when the category list changes, not on filter changes.
    final categories = context.select<CategoryProvider, List<ProductCategory>>(
      (p) => p.categories,
    );
    final names = {for (final c in categories) c.id: c.name};

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns =
            math.max(1, math.min(Responsive.productColumns(width), maxColumns));
        final gap = width < 600 ? 16.0 : 24.0;

        final rows = <Widget>[];
        for (var start = 0; start < products.length; start += columns) {
          final rowItems = products.skip(start).take(columns).toList();
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < columns; i++) ...[
                    if (i > 0) SizedBox(width: gap),
                    Expanded(
                      child: i < rowItems.length
                          ? ProductCard(
                              key: ValueKey(rowItems[i].id),
                              product: rowItems[i],
                              categoryName: names[rowItems[i].categoryId] ?? '',
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          );
          if (start + columns < products.length) {
            rows.add(SizedBox(height: gap));
          }
        }
        return Column(children: rows);
      },
    );
  }
}
