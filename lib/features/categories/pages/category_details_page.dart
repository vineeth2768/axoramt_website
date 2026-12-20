import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/whatsapp_enquiry_button.dart';
import '../../../data/models/category.dart';
import '../../../providers/category_provider.dart';
import '../../../providers/product_provider.dart';
import '../../../shared/layouts/page_scroll.dart';
import '../../../shared/widgets/breadcrumbs.dart';
import '../../../shared/widgets/enquiry_cta_section.dart';
import '../../../shared/widgets/not_found_page.dart';
import '../../../shared/widgets/page_banner.dart';
import '../../products/widgets/product_filter_bar.dart';
import '../../products/widgets/product_grid.dart';
import '../widgets/category_tile.dart';

/// /categories/:categoryId – banner, description, searchable product list.
class CategoryDetailsPage extends StatefulWidget {
  const CategoryDetailsPage({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<CategoryDetailsPage> createState() => _CategoryDetailsPageState();
}

class _CategoryDetailsPageState extends State<CategoryDetailsPage> {
  @override
  void initState() {
    super.initState();
    _select();
  }

  @override
  void didUpdateWidget(covariant CategoryDetailsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.categoryId != widget.categoryId) _select();
  }

  /// Providers must not notify during build, so select after this frame.
  void _select() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context
          .read<CategoryProvider>()
          .selectCategory(widget.categoryId.toLowerCase());
    });
  }

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<CategoryProvider>();
    final products = context.watch<ProductProvider>();

    if (categories.isLoading || products.isLoading) {
      return const PageScroll(children: [LoadingView(height: 560)]);
    }
    if (products.hasError) {
      return PageScroll(
        children: [
          ErrorView(
            message: products.errorMessage ?? 'Could not load products.',
            onRetry: () => products.loadProducts(force: true),
          ),
        ],
      );
    }

    final category = categories.getCategoryById(widget.categoryId);
    if (category == null) {
      return const NotFoundPage(
        title: 'Category not found',
        message: 'We could not find that product category. Browse the full '
            'catalogue instead.',
      );
    }

    // Only apply the category search once this category is selected, so a
    // previous category's search never leaks in on the first frame.
    final isSelected = categories.selectedCategoryId == category.id;
    final all = products.productsByCategory(category.id);
    final results = isSelected
        ? ProductProvider.applyFilters(
            products.products,
            query: categories.searchQuery,
            categoryId: category.id,
            availability: categories.availabilityFilter,
          )
        : all;
    final others =
        categories.categories.where((c) => c.id != category.id).toList();
    final gap = Responsive.sectionSpacing(context);

    return PageScroll(
      children: [
        PageBanner(
          photoId: category.imageId,
          eyebrow: 'Product division',
          title: category.name,
          subtitle: category.tagline,
        ),
        Breadcrumbs(
          items: [
            const BreadcrumbItem('Home', RoutePaths.home),
            const BreadcrumbItem('Products', RoutePaths.products),
            BreadcrumbItem(category.name),
          ],
        ),
        SectionGap(gap * 0.6),
        ContentContainer(
          child: _Intro(category: category, productCount: all.length),
        ),
        SectionGap(gap * 0.5),
        ContentContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductFilterBar(
                query: isSelected ? categories.searchQuery : '',
                onSearch: categories.search,
                availability: isSelected ? categories.availabilityFilter : null,
                onAvailabilityChanged: categories.filterByAvailability,
                resultCount: results.length,
                hasActiveFilters: isSelected &&
                    (categories.searchQuery.isNotEmpty ||
                        categories.availabilityFilter != null),
                onClear: categories.clearFilters,
                searchHint: 'Search in ${category.name}…',
              ),
              const SizedBox(height: 16),
              if (results.isEmpty)
                EmptyView(
                  message: all.isEmpty
                      ? 'New models for this category are coming soon. '
                          'Contact us for current availability.'
                      : 'No products in this category match your search.',
                  actionLabel: all.isEmpty ? null : 'Clear filters',
                  onAction: all.isEmpty ? null : categories.clearFilters,
                )
              else
                ProductGrid(products: results),
            ],
          ),
        ),
        SectionGap(gap),
        ColoredBox(
          color: AppColors.surface,
          child: ContentContainer(
            verticalPadding: gap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  eyebrow: 'Explore more',
                  title: 'Other categories',
                ),
                const SizedBox(height: 40),
                _OtherCategories(categories: others, products: products),
              ],
            ),
          ),
        ),
        const EnquiryCtaSection(),
      ],
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.category, required this.productCount});

  final ProductCategory category;
  final int productCount;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      category.description,
      style: AppText.body(size: 19, color: AppColors.text, height: 1.6),
    );
    final aside = Container(
      padding: const EdgeInsets.all(28),
      color: AppColors.steel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$productCount',
            style: AppText.display(size: 56, color: AppColors.copperBright),
          ),
          Text(
            (productCount == 1 ? 'Model available' : 'Models available')
                .toUpperCase(),
            style: AppText.label(size: 14, color: AppColors.white),
          ),
          const SizedBox(height: 20),
          Text(
            'Can’t find the exact model? We source to order.',
            style: AppText.body(size: 15, color: AppColors.textOnDark),
          ),
          const SizedBox(height: 18),
          const WhatsAppEnquiryButton(expand: true, label: 'Ask our team'),
        ],
      ),
    );
    if (!Responsive.isDesktop(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [text, const SizedBox(height: 32), aside],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 7, child: text),
        const SizedBox(width: 64),
        Expanded(flex: 4, child: aside),
      ],
    );
  }
}

class _OtherCategories extends StatelessWidget {
  const _OtherCategories({required this.categories, required this.products});

  final List<ProductCategory> categories;
  final ProductProvider products;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1000 ? 3 : (width >= 600 ? 2 : 1);
        const gap = 4.0;
        final itemWidth =
            ((width - gap * (columns - 1)) / columns).floorToDouble();
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final c in categories)
              SizedBox(
                width: itemWidth,
                child: CategoryTile(
                  category: c,
                  height: 300,
                  showDescription: false,
                  productCount: products.productsByCategory(c.id).length,
                ),
              ),
          ],
        );
      },
    );
  }
}
