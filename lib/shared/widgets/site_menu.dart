import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routes/route_names.dart';
import '../../core/services/link_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/content_container.dart';
import '../../core/widgets/hover_builder.dart';
import '../../core/widgets/whatsapp_enquiry_button.dart';
import '../../data/models/category.dart';
import '../../providers/category_provider.dart';
import 'nav_items.dart';

/// Panel that drops down below the header: company pages, product divisions
/// and contact details. Columns on wide screens, a scrolling list on phones.
class SiteMenu extends StatelessWidget {
  const SiteMenu({super.key, required this.currentPath, required this.onClose});

  final String currentPath;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final categories = context.select<CategoryProvider, List<ProductCategory>>(
      (p) => p.categories,
    );
    final links = context.read<LinkService>();

    void go(String path) {
      onClose();
      context.go(path);
    }

    final columns = [
      _MenuColumn(
        title: 'Company',
        children: [
          for (final item in navItems)
            _MenuLink(
              label: item.label,
              active: item.isActive(currentPath),
              onTap: () => go(item.path),
            ),
        ],
      ),
      _MenuColumn(
        title: 'Divisions',
        children: [
          for (final c in categories)
            _MenuLink(
              label: c.name,
              active: currentPath == RoutePaths.category(c.id),
              chevron: true,
              onTap: () => go(RoutePaths.category(c.id)),
            ),
        ],
      ),
      _MenuColumn(
        title: 'Contact',
        children: [
          _MenuLink(label: AppConstants.phoneDisplay, onTap: links.callPhone),
          _MenuLink(label: AppConstants.email, onTap: links.sendEmail),
          const SizedBox(height: 16),
          const WhatsAppEnquiryButton(),
        ],
      ),
    ];

    final Widget body;
    if (Responsive.isMobile(context)) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: columns,
      );
    } else {
      body = IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < columns.length; i++) ...[
              if (i > 0) Container(width: 1, color: AppColors.line),
              Expanded(child: columns[i]),
            ],
          ],
        ),
      );
    }

    return Material(
      color: AppColors.white,
      child: SingleChildScrollView(child: RailInset(child: body)),
    );
  }
}

class _MenuColumn extends StatelessWidget {
  const _MenuColumn({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final mobile = Responsive.isMobile(context);
    return Padding(
      padding: mobile
          ? const EdgeInsets.fromLTRB(16, 32, 16, 8)
          : const EdgeInsets.fromLTRB(40, 60, 32, 44),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: AppText.eyebrow(color: AppColors.textMuted),
          ),
          SizedBox(height: mobile ? 12 : 32),
          ...children,
        ],
      ),
    );
  }
}

class _MenuLink extends StatelessWidget {
  const _MenuLink({
    required this.label,
    required this.onTap,
    this.active = false,
    this.chevron = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool active;
  final bool chevron;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      selected: active,
      child: HoverBuilder(
        builder: (context, hovered) {
          final color = active || hovered ? AppColors.copper : AppColors.text;
          return InkWell(
            onTap: onTap,
            hoverColor: Colors.transparent,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: AppText.body(size: 17, color: color, height: 1.4),
                    ),
                  ),
                  if (chevron) Icon(Icons.chevron_right, size: 20, color: color),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
