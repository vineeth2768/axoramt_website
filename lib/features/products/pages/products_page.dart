import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/utils/image_urls.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/state_views.dart';
import '../../../data/models/category.dart';
import '../../../providers/category_provider.dart';
import '../../../providers/product_provider.dart';
import '../../../shared/layouts/page_scroll.dart';
import '../../../shared/widgets/breadcrumbs.dart';
import '../../../shared/widgets/enquiry_cta_section.dart';
import '../../../shared/widgets/page_banner.dart';
import '../widgets/product_filter_bar.dart';
import '../widgets/product_grid.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final gap = Responsive.sectionSpacing(context);
    return PageScroll(
      children: [
        const PageBanner(
          photoId: ImageUrls.heroProducts,
          eyebrow: 'Product catalogue',
          title: 'Our products',
          subtitle:
              'Construction, concrete, material handling, industrial, power and '
              'safety equipment – search the range or browse by category.',
        ),
        const Breadcrumbs(
          items: [
            BreadcrumbItem('Home', RoutePaths.home),
            BreadcrumbItem('Products'),
          ],
        ),
        SectionGap(gap * 0.5),
        const ContentContainer(child: _Catalogue()),
        SectionGap(gap),
        const EnquiryCtaSection(),
      ],
    );
  }
}

class _Catalogue extends StatelessWidget {
  const _Catalogue();

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>();
    final categories = context.select<CategoryProvider, List<ProductCategory>>(
      (p) => p.categories,
    );

    if (products.isLoading) return const LoadingView(height: 480);
    if (products.hasError) {
      return ErrorView(
        message: products.errorMessage ?? 'Could not load products.',
        onRetry: () => products.loadProducts(force: true),
      );
    }

    final results = products.filteredProducts;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProductFilterBar(
          query: products.searchQuery,
          onSearch: products.search,
          categories: categories,
          selectedCategoryId: products.categoryFilter,
          onCategoryChanged: products.filterByCategory,
          availability: products.availabilityFilter,
          onAvailabilityChanged: products.filterByAvailability,
          resultCount: results.length,
          hasActiveFilters: products.hasActiveFilters,
          onClear: products.clearFilters,
        ),
        const SizedBox(height: 16),
        if (results.isEmpty)
          EmptyView(
            message: 'No products match your search. Try another keyword or '
                'clear the filters.',
            actionLabel: 'Clear filters',
            onAction: products.clearFilters,
          )
        else
          ProductGrid(products: results),
      ],
    );
  }
}
