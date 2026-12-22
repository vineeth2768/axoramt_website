import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/hover_builder.dart';
import '../../../core/widgets/whatsapp_enquiry_button.dart';
import '../../../data/models/product.dart';

/// Catalogue card. Designed to sit in an equal-height row (see ProductGrid):
/// the Spacer pushes the actions to the bottom of every card in the row.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.categoryName,
  });

  final Product product;
  final String categoryName;

  void _openDetails(BuildContext context) => context.goNamed(
        RouteNames.productDetails,
        pathParameters: {'id': product.id},
      );

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: MouseCursor.defer,
      builder: (context, hovered) => AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(
            color: hovered ? AppColors.silver : AppColors.border,
          ),
          boxShadow: [
            if (hovered)
              BoxShadow(
                color: AppColors.steelDeep.withValues(alpha: 0.10),
                blurRadius: 28,
                offset: const Offset(0, 14),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              button: true,
              label: 'View details of ${product.name}',
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => _openDetails(context),
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: ClipRect(
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ColoredBox(
                            color: AppColors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: AnimatedScale(
                                scale: hovered ? 1.06 : 1,
                                duration: const Duration(milliseconds: 450),
                                curve: Curves.easeOutCubic,
                                child: AppNetworkImage(
                                  photoId: product.imageId,
                                  requestWidth: 800,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 0,
                            top: 16,
                            child: Container(
                              color: AppColors.copper,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: Text(
                                categoryName.toUpperCase(),
                                style: AppText.label(
                                  size: 11,
                                  color: AppColors.white,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name.toUpperCase(),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.display(size: 18, height: 1.25),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    product.shortDescription,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body(size: 15, height: 1.5),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 16, 18),
              child: Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      // Scales down instead of overflowing on narrow cards.
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: TextButton(
                        onPressed: () => _openDetails(context),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('VIEW DETAILS'),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward, size: 18),
                          ],
                        ),
                      ),
                      ),
                    ),
                  ),
                  WhatsAppEnquiryButton(
                    product: product,
                    style: WhatsAppButtonStyle.icon,
                    iconSize: 44,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
