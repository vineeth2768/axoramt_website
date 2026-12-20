import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/arrow_link.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../data/models/product.dart';
import '../../../providers/product_provider.dart';
import '../../products/widgets/product_grid.dart';

class FeaturedProductsSection extends StatelessWidget {
  const FeaturedProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = Responsive.sectionSpacing(context);
    return ColoredBox(
      color: AppColors.surface,
      child: ContentContainer(
        verticalPadding: spacing,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              eyebrow: 'Featured products',
              title: 'Machines our customers rely on',
              subtitle:
                  'A selection of our most requested equipment – ready for '
                  'enquiry, demonstration and delivery.',
              trailing: ArrowLink(
                label: 'View all products',
                onTap: () => context.goNamed(RouteNames.products),
              ),
            ),
            const SizedBox(height: 48),
            // Selector: rebuild only when status or featured list changes,
            // not when the Products page search/filter changes.
            Selector<ProductProvider, (LoadStatus, List<Product>)>(
              selector: (_, p) => (p.status, p.featuredProducts),
              shouldRebuild: (a, b) =>
                  a.$1 != b.$1 || a.$2.length != b.$2.length,
              builder: (context, data, _) {
                final (status, featured) = data;
                switch (status) {
                  case LoadStatus.initial:
                  case LoadStatus.loading:
                    return const LoadingView();
                  case LoadStatus.error:
                    return ErrorView(
                      message: context.read<ProductProvider>().errorMessage ??
                          'Could not load products.',
                      onRetry: () => context
                          .read<ProductProvider>()
                          .loadProducts(force: true),
                    );
                  case LoadStatus.loaded:
                    return ProductGrid(products: featured.take(8).toList());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
