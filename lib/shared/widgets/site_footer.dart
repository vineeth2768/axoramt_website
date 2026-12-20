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
import '../../core/widgets/content_container.dart';
import '../../core/widgets/hover_builder.dart';
import '../../data/models/category.dart';
import '../../providers/category_provider.dart';
import 'brand_logo.dart';
import 'nav_items.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final size = Responsive.sizeOf(context);

    const brand = _BrandColumn();
    const navigation = _NavigationColumn();
    const categories = _CategoriesColumn();
    const contact = _ContactColumn();

    Widget columns;
    switch (size) {
      case ScreenSize.desktop:
        columns = const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 4, child: brand),
            SizedBox(width: 48),
            Expanded(flex: 2, child: navigation),
            Expanded(flex: 3, child: categories),
            Expanded(flex: 3, child: contact),
          ],
        );
      case ScreenSize.tablet:
        columns = const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            brand,
            SizedBox(height: 48),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: navigation),
                Expanded(child: categories),
                Expanded(child: contact),
              ],
            ),
          ],
        );
      case ScreenSize.mobile:
        columns = const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            brand,
            SizedBox(height: 40),
            navigation,
            SizedBox(height: 36),
            categories,
            SizedBox(height: 36),
            contact,
          ],
        );
    }

    return ColoredBox(
      color: AppColors.steelDeep,
      child: Column(
        children: [
          Container(height: 4, color: AppColors.copper),
          ContentContainer(
            verticalPadding:
                Responsive.value<double>(context, mobile: 56, tablet: 72, desktop: 88),
            child: columns,
          ),
          const _BottomBar(),
        ],
      ),
    );
  }
}

class _FooterHeading extends StatelessWidget {
  const _FooterHeading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(
        text.toUpperCase(),
        style: AppText.eyebrow(color: AppColors.copperBright, size: 14),
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: label,
      child: HoverBuilder(
        builder: (context, hovered) => GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              label,
              style: AppText.body(
                size: 15,
                height: 1.4,
                color: hovered ? AppColors.white : AppColors.textOnDarkMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandColumn extends StatelessWidget {
  const _BrandColumn();

  @override
  Widget build(BuildContext context) {
    final links = context.read<LinkService>();
    final socials = <(FaIconData, String, String)>[
      (FontAwesomeIcons.linkedinIn, 'LinkedIn', AppConstants.linkedInUrl),
      (FontAwesomeIcons.facebookF, 'Facebook', AppConstants.facebookUrl),
      (FontAwesomeIcons.instagram, 'Instagram', AppConstants.instagramUrl),
      (FontAwesomeIcons.youtube, 'YouTube', AppConstants.youTubeUrl),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BrandLogoOnDark(),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Text(
            'Construction, concrete, material handling, industrial and power '
            'equipment – supplied, supported and serviced by a team that '
            'understands your work.',
            style: AppText.body(size: 15, color: AppColors.textOnDarkMuted),
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          children: [
            for (final (icon, name, url) in socials)
              Tooltip(
                message: name,
                child: HoverBuilder(
                  builder: (context, hovered) => GestureDetector(
                    onTap: () => links.openExternal(url),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: hovered ? AppColors.copper : Colors.transparent,
                        border: Border.all(
                          color: hovered
                              ? AppColors.copper
                              : AppColors.textOnDarkMuted.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Center(
                        child: FaIcon(icon, size: 16, color: AppColors.white),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _NavigationColumn extends StatelessWidget {
  const _NavigationColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FooterHeading('Navigation'),
        for (final item in navItems)
          _FooterLink(
            label: item.label,
            onTap: () => context.goNamed(item.routeName),
          ),
      ],
    );
  }
}

class _CategoriesColumn extends StatelessWidget {
  const _CategoriesColumn();

  @override
  Widget build(BuildContext context) {
    final categories = context.select<CategoryProvider, List<ProductCategory>>(
      (p) => p.categories,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FooterHeading('Products'),
        for (final c in categories)
          _FooterLink(
            label: c.name,
            onTap: () => context.goNamed(
              RouteNames.categoryDetails,
              pathParameters: {'categoryId': c.id},
            ),
          ),
      ],
    );
  }
}

class _ContactColumn extends StatelessWidget {
  const _ContactColumn();

  @override
  Widget build(BuildContext context) {
    final links = context.read<LinkService>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FooterHeading('Contact'),
        _ContactLine(
          icon: Icons.phone_outlined,
          text: AppConstants.phoneDisplay,
          onTap: links.callPhone,
        ),
        _ContactLine(
          icon: Icons.mail_outline,
          text: AppConstants.email,
          onTap: links.sendEmail,
        ),
        _ContactLine(
          icon: Icons.location_on_outlined,
          text: '${AppConstants.addressLine1}\n${AppConstants.addressLine2}',
          onTap: links.openMap,
        ),
        const _ContactLine(
          icon: Icons.schedule_outlined,
          text: AppConstants.workingHours,
        ),
      ],
    );
  }
}

class _ContactLine extends StatelessWidget {
  const _ContactLine({required this.icon, required this.text, this.onTap});

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.copperBright),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              text,
              style: AppText.body(
                size: 15,
                height: 1.45,
                color: AppColors.textOnDarkMuted,
              ),
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return content;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(onTap: onTap, child: content),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppColors.textOnDarkMuted.withValues(alpha: 0.18),
          ),
        ),
      ),
      child: ContentContainer(
        verticalPadding: 22,
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          runSpacing: 8,
          spacing: 24,
          children: [
            Text(
              '© $year ${AppConstants.companyName}. All rights reserved.',
              style: AppText.body(size: 13, color: AppColors.textOnDarkMuted),
            ),
            Text(
              'Product images are illustrative.',
              style: AppText.body(size: 13, color: AppColors.textOnDarkMuted),
            ),
          ],
        ),
      ),
    );
  }
}
