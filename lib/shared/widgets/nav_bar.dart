import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/hover_builder.dart';
import '../../core/widgets/whatsapp_enquiry_button.dart';
import 'brand_logo.dart';
import 'nav_items.dart';

/// Fixed top navigation: full links on desktop, compact on tablet,
/// hamburger (opens the end drawer) below [collapseWidth].
class NavBar extends StatelessWidget {
  const NavBar({super.key, required this.currentPath});

  final String currentPath;

  static const double collapseWidth = 900;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final collapsed = width < collapseWidth;
    final compact = width < Responsive.tabletMax;
    final height = compact ? 72.0 : 88.0;
    final gutter = Responsive.gutter(context);

    return Container(
      height: height,
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      padding: EdgeInsets.symmetric(horizontal: gutter),
      child: Row(
        children: [
          BrandLogo(height: compact ? 40 : 50),
          const Spacer(),
          if (collapsed) ...[
            const WhatsAppEnquiryButton(
              style: WhatsAppButtonStyle.icon,
              iconSize: 40,
            ),
            const SizedBox(width: 8),
            Builder(
              builder: (context) => IconButton(
                tooltip: 'Open menu',
                icon: const Icon(Icons.menu, size: 30, color: AppColors.steel),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
            ),
          ] else ...[
            for (final item in navItems)
              _NavLink(
                item: item,
                active: item.isActive(currentPath),
                compact: compact,
              ),
            SizedBox(width: compact ? 12 : 24),
            if (width < 1200)
              const WhatsAppEnquiryButton(
                style: WhatsAppButtonStyle.icon,
                iconSize: 42,
              )
            else
              const WhatsAppEnquiryButton(style: WhatsAppButtonStyle.dark),
          ],
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.item,
    required this.active,
    required this.compact,
  });

  final NavItem item;
  final bool active;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      selected: active,
      label: item.label,
      child: HoverBuilder(
        builder: (context, hovered) {
          final highlight = active || hovered;
          return GestureDetector(
            onTap: () => context.goNamed(item.routeName),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    item.label.toUpperCase(),
                    style: AppText.label(
                      size: compact ? 14 : 15.5,
                      color: highlight ? AppColors.copper : AppColors.steel,
                      letterSpacing: 1.6,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 2,
                    width: active ? 24 : (hovered ? 14 : 0),
                    color: AppColors.copper,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
