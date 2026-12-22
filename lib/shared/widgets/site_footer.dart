import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routes/route_names.dart';
import '../../core/services/link_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/arrow_link.dart';
import '../../core/widgets/hover_builder.dart';
import '../../data/models/category.dart';
import '../../providers/category_provider.dart';
import 'brand_logo.dart';
import 'nav_items.dart';

final _line = BorderSide(color: AppColors.white.withValues(alpha: 0.65));

/// Footer drawn as a ruled grid that continues the page rail.
class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final desktop = Responsive.isDesktop(context);
    final mobile = Responsive.isMobile(context);
    final links = context.read<LinkService>();
    final categories = context.select<CategoryProvider, List<ProductCategory>>(
      (p) => p.categories,
    );

    final catalogue = _Cell(
      child: _Promo(
        title: 'Product range',
        link: 'Browse catalogue',
        onTap: () => context.goNamed(RouteNames.products),
      ),
    );
    final service = _Cell(
      child: _Promo(
        title: 'Service & parts',
        link: 'Our services',
        onTap: () => context.goNamed(RouteNames.services),
      ),
    );
    final help = _Cell(
      child: Wrap(
        spacing: 28,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const _PromoTitle('Need help?'),
          ArrowLink(
            label: 'Contact us',
            color: AppColors.white,
            onTap: () => context.goNamed(RouteNames.contact),
          ),
        ],
      ),
    );
    const socials = _Cell(child: _Socials());
    final company = _Cell(
      top: true,
      child: _LinkColumn(
        title: 'About us',
        links: [
          for (final item in navItems)
            (item.label, () => context.goNamed(item.routeName)),
        ],
      ),
    );
    final divisions = _Cell(
      top: true,
      child: _LinkColumn(
        title: 'Divisions',
        links: [
          for (final c in categories)
            (c.name, () => context.go(RoutePaths.category(c.id))),
        ],
      ),
    );
    final contact = _Cell(
      top: true,
      child: _LinkColumn(
        title: 'Contact',
        links: [
          (AppConstants.phoneDisplay, links.callPhone),
          (AppConstants.email, links.sendEmail),
          (AppConstants.fullAddress, links.openMap),
          (AppConstants.workingHours, null),
        ],
      ),
    );

    final Widget grid;
    if (mobile) {
      grid = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 48, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: BrandLogoOnDark(markHeight: 48),
            ),
          ),
          for (final cell in [
            catalogue,
            service,
            help,
            socials,
            company,
            divisions,
            contact,
          ])
            DecoratedBox(
              decoration: BoxDecoration(border: Border(bottom: _line)),
              child: cell,
            ),
        ],
      );
    } else {
      final edge = desktop ? 128.0 : 0.0;
      grid = Column(
        children: [
          _GridRow(edge: edge, cells: [
            Expanded(child: catalogue),
            Expanded(child: service),
          ]),
          _GridRow(edge: edge, cells: [
            Expanded(flex: 11, child: help),
            const Expanded(flex: 5, child: socials),
          ]),
          _GridRow(
            edge: edge,
            corner: const _BackToTop(),
            cells: [
              Expanded(child: company),
              Expanded(child: divisions),
              Expanded(child: contact),
            ],
          ),
        ],
      );
    }

    return ColoredBox(
      color: AppColors.steel,
      child: Stack(
        children: [
          if (desktop)
            const Positioned(
              left: 18,
              top: 62,
              child: BrandLogoOnDark(markHeight: 34),
            ),
          Padding(
            padding: EdgeInsets.only(left: Responsive.rail(context)),
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(left: desktop ? _line : BorderSide.none),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  grid,
                  Padding(
                    // Leaves room for the floating WhatsApp button.
                    padding: EdgeInsets.fromLTRB(
                      mobile ? 16 : 40,
                      28,
                      96,
                      mobile ? 36 : 28,
                    ),
                    child: Text(
                      '© ${DateTime.now().year} ${AppConstants.companyName} / '
                              'Product images are illustrative'
                          .toUpperCase(),
                      style: AppText.eyebrow(color: AppColors.white)
                          .copyWith(letterSpacing: 0, height: 1.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Row of cells separated by vertical rules, closed by a bottom rule.
class _GridRow extends StatelessWidget {
  const _GridRow({required this.cells, required this.edge, this.corner});

  final List<Widget> cells;

  /// Width of the empty column at the right edge.
  final double edge;
  final Widget? corner;

  @override
  Widget build(BuildContext context) {
    final rule = Container(width: 1, color: _line.color);
    return DecoratedBox(
      decoration: BoxDecoration(border: Border(bottom: _line)),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < cells.length; i++) ...[
              if (i > 0) rule,
              cells[i],
            ],
            if (edge > 0) ...[
              rule,
              SizedBox(
                width: edge,
                child: Align(alignment: Alignment.bottomLeft, child: corner),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({required this.child, this.top = false});

  final Widget child;
  final bool top;

  @override
  Widget build(BuildContext context) {
    final mobile = Responsive.isMobile(context);
    return Container(
      constraints: BoxConstraints(minHeight: mobile ? 0 : 200),
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 16 : (Responsive.isDesktop(context) ? 40 : 24),
        vertical: mobile ? 36 : 56,
      ),
      alignment: top ? Alignment.topLeft : Alignment.centerLeft,
      child: child,
    );
  }
}

class _PromoTitle extends StatelessWidget {
  const _PromoTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text.toUpperCase(),
        style: AppText.display(
          size: Responsive.value(context, mobile: 28, tablet: 30, desktop: 38),
          color: AppColors.white,
          height: 1.2,
        ),
      );
}

class _Promo extends StatelessWidget {
  const _Promo({required this.title, required this.link, required this.onTap});

  final String title;
  final String link;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PromoTitle(title),
          const SizedBox(height: 4),
          ArrowLink(label: link, color: AppColors.white, onTap: onTap),
        ],
      );
}

class _Socials extends StatelessWidget {
  const _Socials();

  @override
  Widget build(BuildContext context) {
    final links = context.read<LinkService>();
    final socials = <(FaIconData, String, String)>[
      (FontAwesomeIcons.facebook, 'Facebook', AppConstants.facebookUrl),
      (FontAwesomeIcons.instagram, 'Instagram', AppConstants.instagramUrl),
      (FontAwesomeIcons.linkedin, 'LinkedIn', AppConstants.linkedInUrl),
      (FontAwesomeIcons.youtube, 'YouTube', AppConstants.youTubeUrl),
    ];
    return Wrap(
      spacing: 12,
      children: [
        for (final (icon, name, url) in socials)
          IconButton(
            tooltip: name,
            onPressed: () => links.openExternal(url),
            hoverColor: AppColors.copper,
            icon: FaIcon(icon, size: 26, color: AppColors.white),
          ),
      ],
    );
  }
}

class _LinkColumn extends StatelessWidget {
  const _LinkColumn({required this.title, required this.links});

  final String title;
  final List<(String, VoidCallback?)> links;

  @override
  Widget build(BuildContext context) {
    TextStyle style(bool hovered) => AppText.body(
          size: 17,
          height: 1.5,
          color: hovered ? AppColors.copperLight : AppColors.white,
        ).copyWith(letterSpacing: 0.6);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: AppText.eyebrow(color: AppColors.white),
        ),
        const SizedBox(height: 28),
        for (final (label, onTap) in links)
          if (onTap == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(label, style: style(false)),
            )
          else
            Semantics(
              link: true,
              child: HoverBuilder(
                builder: (context, hovered) => GestureDetector(
                  onTap: onTap,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(label, style: style(hovered)),
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

class _BackToTop extends StatelessWidget {
  const _BackToTop();

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: 'Back to top',
        padding: const EdgeInsets.all(12),
        icon: const Icon(Icons.arrow_upward, color: AppColors.white, size: 26),
        onPressed: () => Scrollable.of(context).position.animateTo(
              0,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOutCubic,
            ),
      );
}
