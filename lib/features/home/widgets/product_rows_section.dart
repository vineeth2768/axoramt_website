import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/arrow_link.dart';
import '../../../core/widgets/card_slider.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/hover_builder.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../data/models/category.dart';
import '../../../data/models/product.dart';
import '../../../providers/category_provider.dart';
import '../../../providers/product_provider.dart';

/// "Our products": one row per category – a copper panel with arrows, then
/// the category's machines running to the right edge of the screen.
class ProductRowsSection extends StatelessWidget {
  const ProductRowsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<CategoryProvider>();
    final products = context.watch<ProductProvider>();

    final Widget body;
    if (products.hasError) {
      body = ErrorView(
        message: products.errorMessage ?? 'Could not load products.',
        onRetry: () => products.loadProducts(force: true),
      );
    } else if (categories.isLoading || products.isLoading) {
      body = const LoadingView(height: 460);
    } else {
      body = Column(
        children: [
          for (final (i, c) in categories.categories.indexed) ...[
            if (i > 0) const SizedBox(height: 20),
            _CategoryRow(
              category: c,
              products: products.productsByCategory(c.id),
            ),
          ],
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const ContentContainer(child: SectionHeader(title: 'Our products')),
        SizedBox(height: Responsive.isMobile(context) ? 32 : 60),
        body,
      ],
    );
  }
}

class _CategoryRow extends StatefulWidget {
  const _CategoryRow({required this.category, required this.products});

  final ProductCategory category;
  final List<Product> products;

  @override
  State<_CategoryRow> createState() => _CategoryRowState();
}

class _CategoryRowState extends State<_CategoryRow> {
  static const _gap = 16.0;
  static const _height = 350.0;
  static const _cardWidth = 251.0;
  static const _minInfoWidth = 300.0;

  final _controller = CardSliderController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final category = widget.category;
    void open() => context.go(RoutePaths.category(category.id));

    final name = Semantics(
      link: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: open,
          child: Text(
            category.name.toUpperCase(),
            style: AppText.display(
              size: isMobile ? 17 : 25,
              color: AppColors.white,
            ),
          ),
        ),
      ),
    );
    final arrows = SliderArrows(controller: _controller, step: _cardWidth + _gap);

    final cards = LayoutBuilder(
      builder: (context, constraints) {
        final lead = isMobile ? Responsive.gutter(context) : _gap;
        final used = lead + widget.products.length * (_cardWidth + _gap);
        // The closing info card takes whatever room is left in the row.
        final rest = constraints.maxWidth - used;
        return ListView(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(left: lead),
          children: [
            for (final p in widget.products)
              Padding(
                padding: const EdgeInsets.only(right: _gap),
                child: SizedBox(
                  width: _cardWidth,
                  child: _MachineCard(product: p),
                ),
              ),
            SizedBox(
              width: rest < _minInfoWidth ? _minInfoWidth : rest,
              child: _InfoCard(category: category, onTap: open),
            ),
          ],
        );
      },
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: AppColors.copper,
            constraints: const BoxConstraints(minHeight: 72),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(children: [Expanded(child: name), arrows]),
          ),
          const SizedBox(height: 16),
          SizedBox(height: _height, child: cards),
          const SizedBox(height: 20),
        ],
      );
    }
    return Padding(
      padding: EdgeInsets.only(left: Responsive.contentLeft(context)),
      child: SizedBox(
        height: _height,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 256,
              color: AppColors.copper,
              padding: const EdgeInsets.fromLTRB(20, 36, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(alignment: Alignment.centerRight, child: arrows),
                  const Spacer(),
                  name,
                ],
              ),
            ),
            Expanded(child: cards),
          ],
        ),
      ),
    );
  }
}

class _MachineCard extends StatelessWidget {
  const _MachineCard({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    void open() => context.go(RoutePaths.product(product.id));
    return Semantics(
      link: true,
      label: product.name,
      excludeSemantics: true,
      onTap: open,
      child: HoverBuilder(
        builder: (context, hovered) => GestureDetector(
          onTap: open,
          child: ColoredBox(
            color: AppColors.white,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 70),
                  child: AnimatedScale(
                    scale: hovered ? 1.06 : 1,
                    duration: const Duration(milliseconds: 450),
                    curve: Curves.easeOutCubic,
                    child: AppNetworkImage(
                      photoId: product.imageId,
                      requestWidth: 600,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0, 0.3, 1],
                      colors: [
                        Color(0x14000000),
                        Color(0x14000000),
                        Color(0xB8000000),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      // Every machine is a ZENTOR; the row reads better
                      // without repeating the brand.
                      product.name.replaceFirst('ZENTOR ', '').toUpperCase(),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.display(size: 22, color: AppColors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.category, required this.onTap});

  final ProductCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceAlt,
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(category.tagline, style: AppText.display(size: 22, height: 1.3)),
          const SizedBox(height: 14),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Text(
                category.description,
                overflow: TextOverflow.fade,
                style: AppText.body(size: 15.5, color: AppColors.steel),
              ),
            ),
          ),
          ArrowLink(label: 'View range', onTap: onTap, size: 16),
        ],
      ),
    );
  }
}
