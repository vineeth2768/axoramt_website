import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/availability_badge.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/whatsapp_enquiry_button.dart';
import '../../../data/models/product.dart';
import '../../../providers/category_provider.dart';
import '../../../providers/product_provider.dart';
import '../../../shared/layouts/page_scroll.dart';
import '../../../shared/widgets/breadcrumbs.dart';
import '../../../shared/widgets/enquiry_cta_section.dart';
import '../../../shared/widgets/not_found_page.dart';
import '../widgets/product_grid.dart';
import '../widgets/spec_table.dart';

/// /products/:id – works on refresh and deep links: it waits for the
/// catalogue to load, then shows the product or a not-found state.
class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    if (provider.isLoading) {
      return const PageScroll(children: [LoadingView(height: 560)]);
    }
    if (provider.hasError) {
      return PageScroll(
        children: [
          ErrorView(
            message: provider.errorMessage ?? 'Could not load this product.',
            onRetry: () => provider.loadProducts(force: true),
          ),
        ],
      );
    }

    final product = provider.getProductById(productId);
    if (product == null) {
      return const NotFoundPage(
        title: 'Product not found',
        message: 'This product is no longer listed or the link is incorrect. '
            'Browse the catalogue to find what you need.',
      );
    }

    final categoryName =
        context.watch<CategoryProvider>().categoryName(product.categoryId);
    final related = provider.relatedProducts(product);
    final gap = Responsive.sectionSpacing(context);

    return PageScroll(
      children: [
        Breadcrumbs(
          items: [
            const BreadcrumbItem('Home', RoutePaths.home),
            const BreadcrumbItem('Products', RoutePaths.products),
            if (categoryName.isNotEmpty)
              BreadcrumbItem(
                categoryName,
                RoutePaths.category(product.categoryId),
              ),
            BreadcrumbItem(product.name),
          ],
        ),
        SectionGap(gap * 0.5),
        ContentContainer(
          child: _ProductOverview(product: product, categoryName: categoryName),
        ),
        SectionGap(gap * 0.75),
        ContentContainer(child: _DescriptionAndSpecs(product: product)),
        if (related.isNotEmpty) ...[
          SectionGap(gap),
          ColoredBox(
            color: AppColors.surface,
            child: ContentContainer(
              verticalPadding: gap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    eyebrow: 'You may also need',
                    title: 'Related products',
                  ),
                  const SizedBox(height: 40),
                  ProductGrid(products: related),
                ],
              ),
            ),
          ),
        ] else
          SectionGap(gap),
        EnquiryCtaSection(
          title: 'Interested in the ${product.name}?',
          message: 'Message us on WhatsApp for pricing, availability, '
              'delivery time and the full technical datasheet.',
        ),
      ],
    );
  }
}

class _ProductOverview extends StatelessWidget {
  const _ProductOverview({required this.product, required this.categoryName});

  final Product product;
  final String categoryName;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    final image = AspectRatio(
      aspectRatio: 4 / 3,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.border),
        ),
        padding: const EdgeInsets.all(16),
        child: AppNetworkImage(
          photoId: product.imageId,
          requestWidth: 1600,
          fit: BoxFit.contain,
          semanticLabel: product.name,
        ),
      ),
    );

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => context.goNamed(
              RouteNames.categoryDetails,
              pathParameters: {'categoryId': product.categoryId},
            ),
            child: Text(
              categoryName.toUpperCase(),
              style: AppText.eyebrow(),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          product.name.toUpperCase(),
          style: AppText.display(
            size: Responsive.value<double>(
              context,
              mobile: 40,
              tablet: 52,
              desktop: 60,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 24,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            AvailabilityBadge(availability: product.availability),
            Text(
              product.priceLabel,
              style: AppText.label(size: 16, color: AppColors.steel),
            ),
            Text(
              'ID: ${product.id.toUpperCase()}',
              style: AppText.label(size: 14, color: AppColors.textMuted),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          product.shortDescription,
          style: AppText.body(size: 18, color: AppColors.text),
        ),
        if (product.highlights.isNotEmpty) ...[
          const SizedBox(height: 24),
          for (final h in product.highlights)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 3),
                    child: Icon(
                      Icons.check_circle_outline,
                      size: 20,
                      color: AppColors.copper,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(h, style: AppText.body(size: 16))),
                ],
              ),
            ),
        ],
        const SizedBox(height: 32),
        WhatsAppEnquiryButton(product: product, expand: isMobile),
        const SizedBox(height: 14),
        Text(
          'Opens WhatsApp with a message about this product.',
          style: AppText.body(size: 13.5),
        ),
      ],
    );

    if (!isDesktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [image, const SizedBox(height: 36), info],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 7, child: image),
        const SizedBox(width: 64),
        Expanded(flex: 5, child: info),
      ],
    );
  }
}

class _DescriptionAndSpecs extends StatelessWidget {
  const _DescriptionAndSpecs({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final description = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _BlockTitle('Product description'),
        Text(product.description, style: AppText.body(size: 17)),
      ],
    );
    final specs = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _BlockTitle('Technical specifications'),
        SpecTable(specs: product.specifications),
        const SizedBox(height: 12),
        Text(
          'Specifications are indicative and may vary by configuration.',
          style: AppText.body(size: 13.5),
        ),
      ],
    );

    if (!Responsive.isDesktop(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [description, const SizedBox(height: 48), specs],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: description),
        const SizedBox(width: 64),
        Expanded(child: specs),
      ],
    );
  }
}

class _BlockTitle extends StatelessWidget {
  const _BlockTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text.toUpperCase(), style: AppText.display(size: 30)),
          const SizedBox(height: 10),
          Container(width: 36, height: 2, color: AppColors.copper),
        ],
      ),
    );
  }
}
