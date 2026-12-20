import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/image_urls.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/content_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/demo_data/company_content.dart';

class AboutPreviewSection extends StatelessWidget {
  const AboutPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    final image = AspectRatio(
      aspectRatio: isDesktop ? 4 / 5 : 16 / 10,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const AppNetworkImage(
            photoId: ImageUrls.aboutTeam,
            requestWidth: 1200,
            semanticLabel: 'Construction professional on site',
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              color: AppColors.copper,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    CompanyContent.stats.first.value,
                    style: AppText.display(size: 52, color: AppColors.white),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    CompanyContent.stats.first.label.toUpperCase(),
                    style: AppText.label(size: 13, color: AppColors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'About our company',
          title: 'Your partner in heavy equipment',
        ),
        const SizedBox(height: 24),
        Text(
          CompanyContent.aboutIntro,
          style: AppText.body(size: 18, color: AppColors.text),
        ),
        const SizedBox(height: 16),
        Text(CompanyContent.aboutLong, style: AppText.body()),
        const SizedBox(height: 36),
        _MissionVision(isDesktop: isDesktop),
        const SizedBox(height: 36),
        OutlinedButton(
          onPressed: () => context.goNamed(RouteNames.about),
          child: const Text('LEARN MORE ABOUT US'),
        ),
      ],
    );

    return ContentContainer(
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: image),
                const SizedBox(width: 80),
                Expanded(flex: 6, child: text),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [image, const SizedBox(height: 48), text],
            ),
    );
  }
}

class _MissionVision extends StatelessWidget {
  const _MissionVision({required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    const mission = _Statement(
      icon: Icons.flag_outlined,
      title: 'Our mission',
      text: CompanyContent.mission,
    );
    const vision = _Statement(
      icon: Icons.visibility_outlined,
      title: 'Our vision',
      text: CompanyContent.vision,
    );
    if (Responsive.isMobile(context)) {
      return const Column(
        children: [mission, SizedBox(height: 28), vision],
      );
    }
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: mission),
        SizedBox(width: 32),
        Expanded(child: vision),
      ],
    );
  }
}

class _Statement extends StatelessWidget {
  const _Statement({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 20),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: AppColors.copper, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: AppColors.copper),
              const SizedBox(width: 10),
              Text(
                title.toUpperCase(),
                style: AppText.label(size: 17, letterSpacing: 1.4),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(text, style: AppText.body(size: 15.5)),
        ],
      ),
    );
  }
}
