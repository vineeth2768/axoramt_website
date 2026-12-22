import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/services/link_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

/// Stylised map placeholder. Swap for an embedded map (e.g. a Google Maps
/// iframe via HtmlElementView) once the real address is confirmed.
class MapPlaceholder extends StatelessWidget {
  const MapPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: AppColors.surfaceAlt),
          const CustomPaint(painter: _GridPainter()),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 56,
                    color: AppColors.copper,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppConstants.brandShort,
                    style: AppText.display(size: 24),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AppConstants.fullAddress,
                    textAlign: TextAlign.center,
                    style: AppText.body(size: 15),
                  ),
                  const SizedBox(height: 20),
                  OutlinedButton.icon(
                    onPressed: () => context.read<LinkService>().openMap(),
                    icon: const Icon(Icons.map_outlined, size: 18),
                    label: const Text('OPEN IN GOOGLE MAPS'),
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

class _GridPainter extends CustomPainter {
  const _GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final minor = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;
    final road = Paint()
      ..color = AppColors.white
      ..strokeWidth = 14;
    const step = 48.0;
    for (var x = 0.0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), minor);
    }
    for (var y = 0.0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), minor);
    }
    // A few "roads" for a map-like feel.
    canvas
      ..drawLine(
        Offset(0, size.height * 0.62),
        Offset(size.width, size.height * 0.48),
        road,
      )
      ..drawLine(
        Offset(size.width * 0.3, 0),
        Offset(size.width * 0.42, size.height),
        road,
      )
      ..drawLine(
        Offset(size.width * 0.72, 0),
        Offset(size.width * 0.66, size.height),
        road,
      );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
