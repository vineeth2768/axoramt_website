import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/whatsapp_enquiry_button.dart';
import 'nav_items.dart';

/// Slide-in navigation for small screens.
class MobileMenu extends StatelessWidget {
  const MobileMenu({super.key, required this.currentPath});

  final String currentPath;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.steelDeep,
      shape: const RoundedRectangleBorder(),
      width: 320,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 12, 20, 28),
          child: ListView(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: 'Close menu',
                  icon: const Icon(Icons.close, color: AppColors.white),
                  onPressed: () => Scaffold.of(context).closeEndDrawer(),
                ),
              ),
              const SizedBox(height: 12),
              for (final item in navItems)
                _MenuLink(item: item, active: item.isActive(currentPath)),
              const SizedBox(height: 32),
              const WhatsAppEnquiryButton(expand: true),
              const SizedBox(height: 20),
              Text(
                AppConstants.phoneDisplay,
                style: AppText.label(color: AppColors.textOnDark, size: 16),
              ),
              const SizedBox(height: 4),
              Text(
                AppConstants.email,
                style: AppText.body(color: AppColors.textOnDarkMuted, size: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuLink extends StatelessWidget {
  const _MenuLink({required this.item, required this.active});

  final NavItem item;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Scaffold.of(context).closeEndDrawer();
        context.goNamed(item.routeName);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: active ? 18 : 0,
              height: 2,
              margin: EdgeInsets.only(right: active ? 12 : 0),
              color: AppColors.copperBright,
            ),
            Text(
              item.label.toUpperCase(),
              style: AppText.display(
                size: 30,
                color: active ? AppColors.copperBright : AppColors.white,
                height: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
