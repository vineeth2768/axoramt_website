import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/utils/image_urls.dart';
import '../../../core/widgets/photo_card.dart';
import '../../../data/models/category.dart';

/// Division cards in up to three equal columns.
class CategoryTileGrid extends StatelessWidget {
  const CategoryTileGrid({super.key, required this.categories});

  final List<ProductCategory> categories;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 840 ? 3 : (width >= 560 ? 2 : 1);
        const gap = 16.0;
        final itemWidth =
            ((width - gap * (columns - 1)) / columns).floorToDouble();
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final c in categories)
              SizedBox(
                width: itemWidth,
                height: itemWidth.clamp(320.0, 440.0),
                child: PhotoCard(
                  photoId: ImageUrls.division(c.id) ?? c.imageId,
                  title: c.name,
                  titleSize: 28,
                  description: c.description,
                  link: 'Read more',
                  onTap: () => context.go(RoutePaths.category(c.id)),
                ),
              ),
          ],
        );
      },
    );
  }
}
