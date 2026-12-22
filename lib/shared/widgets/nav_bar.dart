import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/hover_builder.dart';
import 'brand_logo.dart';
import 'nav_items.dart';

/// Fixed header: logo over the page rail, quick links and a square menu
/// button that opens the full [SiteMenu].
class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.currentPath,
    required this.menuOpen,
    required this.onMenuPressed,
  });

  final String currentPath;
  final bool menuOpen;
  final VoidCallback onMenuPressed;

  @override
  Widget build(BuildContext context) {
    final size = Responsive.sizeOf(context);
    final quickLinks = navItems.where((i) => i.path != RoutePaths.home).toList();

    return Container(
      height: Responsive.headerHeight + 1,
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (size == ScreenSize.desktop)
            SizedBox(
              width: Responsive.rail(context),
              child: const Center(child: BrandLogo(height: 36)),
            )
          else
            Padding(
              padding: EdgeInsets.only(left: Responsive.gutter(context)),
              child: const Center(child: BrandLogo(height: 40)),
            ),
          const Spacer(),
          IconButton(
            tooltip: 'Search products',
            icon: const Icon(Icons.search, size: 28, color: AppColors.steel),
            onPressed: () => context.goNamed(RouteNames.products),
          ),
          const SizedBox(width: 8),
          if (size != ScreenSize.mobile)
            for (var i = 0; i < quickLinks.length; i++) ...[
              if (i > 0)
                Center(
                  child: Container(width: 2, height: 21, color: AppColors.line),
                ),
              _QuickLink(
                item: quickLinks[i],
                active: quickLinks[i].isActive(currentPath),
              ),
            ],
          SizedBox(width: size == ScreenSize.mobile ? 0 : 16),
          _MenuButton(open: menuOpen, onPressed: onMenuPressed),
        ],
      ),
    );
  }
}

class _QuickLink extends StatelessWidget {
  const _QuickLink({required this.item, required this.active});

  final NavItem item;
  final bool active;

  @override
  Widget build(BuildContext context) {
    void open() => context.goNamed(item.routeName);
    return Semantics(
      link: true,
      selected: active,
      label: item.label,
      excludeSemantics: true,
      onTap: open,
      child: HoverBuilder(
        builder: (context, hovered) => GestureDetector(
          onTap: open,
          behavior: HitTestBehavior.opaque,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                item.shortLabel.toUpperCase(),
                style: AppText.label(
                  size: Responsive.isDesktop(context) ? 17 : 14,
                  weight: FontWeight.w400,
                  letterSpacing: 0,
                  color: active || hovered ? AppColors.copper : AppColors.steel,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({required this.open, required this.onPressed});

  final bool open;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final label = open ? 'Close menu' : 'Open menu';
    const bar = SizedBox(
      width: 42,
      height: 5,
      child: ColoredBox(color: AppColors.white),
    );
    return Semantics(
      button: true,
      expanded: open,
      label: label,
      excludeSemantics: true,
      onTap: onPressed,
      child: Material(
        color: AppColors.copper,
        child: InkWell(
          onTap: onPressed,
          hoverColor: AppColors.copperDark,
          child: SizedBox(
            width: Responsive.headerHeight + 1,
            child: open
                ? const Icon(Icons.close, size: 52, color: AppColors.white)
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      bar,
                      const SizedBox(height: 8),
                      Text(
                        'MENU',
                        style: AppText.eyebrow(color: AppColors.white)
                            .copyWith(height: 1.15),
                      ),
                      const SizedBox(height: 8),
                      bar,
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
