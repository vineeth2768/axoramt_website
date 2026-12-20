import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/arrow_link.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../providers/category_provider.dart';
import '../../../providers/product_provider.dart';
import '../../categories/widgets/category_tile.dart';

/// "Our divisions": four large photographic category tiles.
class DivisionsSection extends StatelessWidget {
  const DivisionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoryProvider>();
    final products = context.watch<ProductProvider>();
    final divisions = provider.majorDivisions.take(4).toList();
    final size = Responsive.sizeOf(context);

    Widget body;
    if (provider.isLoading) {
      body = const LoadingView(height: 460);
    } else {
      final tiles = [
        for (var i = 0; i < divisions.length; i++)
          CategoryTile(
            category: divisions[i],
            index: i,
            productCount: products.isLoading
                ? null
                : products.productsByCategory(divisions[i].id).length,
            height: size == ScreenSize.desktop ? 520 : 400,
          ),
      ];
      body = switch (size) {
        ScreenSize.desktop => Row(
            children: [
              for (var i = 0; i < tiles.length; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Expanded(child: tiles[i]),
              ],
            ],
          ),
        ScreenSize.tablet => _TwoColumn(tiles: tiles),
        ScreenSize.mobile => Column(
            children: [
              for (var i = 0; i < tiles.length; i++) ...[
                if (i > 0) const SizedBox(height: 4),
                tiles[i],
              ],
            ],
          ),
      };
    }

    return Column(
      children: [
        ContentContainer(
          child: SectionHeader(
            eyebrow: 'Our product divisions',
            title: 'Equipment for every stage of the job',
            subtitle:
                'From earthmoving to concrete, lifting and power – explore the '
                'divisions that keep construction and industry moving.',
            trailing: ArrowLink(
              label: 'All categories',
              onTap: () => context.goNamed(RouteNames.products),
            ),
          ),
        ),
        const SizedBox(height: 48),
        // Edge-to-edge on desktop for an IMER-like editorial feel.
        if (size == ScreenSize.desktop)
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.gutter(context) / 2,
            ),
            child: body,
          )
        else
          ContentContainer(child: body),
      ],
    );
  }
}

class _TwoColumn extends StatelessWidget {
  const _TwoColumn({required this.tiles});

  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < tiles.length; i += 2) {
      if (i > 0) rows.add(const SizedBox(height: 4));
      rows.add(
        Row(
          children: [
            Expanded(child: tiles[i]),
            const SizedBox(width: 4),
            Expanded(
              child: i + 1 < tiles.length ? tiles[i + 1] : const SizedBox(),
            ),
          ],
        ),
      );
    }
    return Column(children: rows);
  }
}
