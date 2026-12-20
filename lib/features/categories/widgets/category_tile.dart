import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/hover_builder.dart';
import '../../../data/models/category.dart';

/// Large photographic division tile with name, description and
/// "Explore" action. The whole tile is clickable.
class CategoryTile extends StatelessWidget {
  const CategoryTile({
    super.key,
    required this.category,
    this.height = 460,
    this.index,
    this.productCount,
    this.showDescription = true,
  });

  final ProductCategory category;
  final double height;

  /// Optional running number shown as "01", "02"…
  final int? index;
  final int? productCount;
  final bool showDescription;

  @override
  Widget build(BuildContext context) {
    void open() => context.goNamed(
          RouteNames.categoryDetails,
          pathParameters: {'categoryId': category.id},
        );

    return Semantics(
      button: true,
      label: 'Explore ${category.name}',
      child: HoverBuilder(
        builder: (context, hovered) => GestureDetector(
          onTap: open,
          child: SizedBox(
            height: height,
            child: ClipRect(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AnimatedScale(
                    scale: hovered ? 1.06 : 1,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOutCubic,
                    child: AppNetworkImage(
                      photoId: category.imageId,
                      requestWidth: 1000,
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.25, 1],
                        colors: [
                          AppColors.steelDeep.withValues(alpha: 0.05),
                          AppColors.steelDeep.withValues(
                            alpha: hovered ? 0.95 : 0.88,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (index != null)
                          Text(
                            (index! + 1).toString().padLeft(2, '0'),
                            style: AppText.display(
                              size: 22,
                              color: AppColors.copperBright,
                            ),
                          ),
                        const Spacer(),
                        Text(
                          category.name.toUpperCase(),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.display(
                            size: 34,
                            color: AppColors.white,
                            height: 1,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: hovered ? 64 : 36,
                          height: 2,
                          color: AppColors.copperBright,
                        ),
                        if (showDescription) ...[
                          const SizedBox(height: 14),
                          Text(
                            category.description,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body(
                              size: 15,
                              height: 1.5,
                              color: AppColors.textOnDark,
                            ),
                          ),
                        ],
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Text(
                              'EXPLORE',
                              style: AppText.label(
                                size: 14.5,
                                color: AppColors.white,
                                letterSpacing: 2,
                              ),
                            ),
                            AnimatedPadding(
                              duration: const Duration(milliseconds: 200),
                              padding: EdgeInsets.only(left: hovered ? 14 : 8),
                              child: const Icon(
                                Icons.arrow_forward,
                                size: 18,
                                color: AppColors.copperBright,
                              ),
                            ),
                            const Spacer(),
                            if (productCount != null)
                              Text(
                                '$productCount '
                                '${productCount == 1 ? 'MODEL' : 'MODELS'}',
                                style: AppText.label(
                                  size: 13,
                                  color: AppColors.textOnDarkMuted,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
