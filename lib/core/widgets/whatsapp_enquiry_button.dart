import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../data/models/product.dart';
import '../services/whatsapp_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

enum WhatsAppButtonStyle {
  /// Round green icon – used on every product card.
  icon,

  /// Full-width/regular green button with label.
  filled,

  /// Dark steel button with green icon – used in the navigation bar.
  dark,
}

/// The only WhatsApp button in the app. Pass a [product] for a product
/// enquiry, or leave it null for a general enquiry. All URL/message logic
/// lives in [WhatsAppService].
class WhatsAppEnquiryButton extends StatelessWidget {
  const WhatsAppEnquiryButton({
    super.key,
    this.product,
    this.style = WhatsAppButtonStyle.filled,
    this.label,
    this.expand = false,
    this.iconSize = 40,
  });

  final Product? product;
  final WhatsAppButtonStyle style;
  final String? label;
  final bool expand;
  final double iconSize;

  String get _label =>
      label ?? (product == null ? 'WhatsApp Enquiry' : 'Enquire on WhatsApp');

  String get _tooltip => product == null
      ? 'Chat with us on WhatsApp'
      : 'Enquire about ${product!.name} on WhatsApp';

  Future<void> _onPressed(BuildContext context) async {
    final service = context.read<WhatsAppService>();
    final messenger = ScaffoldMessenger.maybeOf(context);
    final opened = product == null
        ? await service.openGeneralEnquiry()
        : await service.openProductEnquiry(product!);
    if (!opened) {
      messenger?.showSnackBar(
        const SnackBar(
          content: Text('Could not open WhatsApp. Please try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (style) {
      case WhatsAppButtonStyle.icon:
        return Tooltip(
          message: _tooltip,
          child: Semantics(
            button: true,
            label: _tooltip,
            child: Material(
              color: AppColors.whatsApp,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => _onPressed(context),
                child: SizedBox(
                  width: iconSize,
                  height: iconSize,
                  child: Center(
                    child: FaIcon(
                      FontAwesomeIcons.whatsapp,
                      color: AppColors.white,
                      size: iconSize * 0.55,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      case WhatsAppButtonStyle.filled:
      case WhatsAppButtonStyle.dark:
        final dark = style == WhatsAppButtonStyle.dark;
        final button = ElevatedButton.icon(
          onPressed: () => _onPressed(context),
          icon: FaIcon(
            FontAwesomeIcons.whatsapp,
            size: 20,
            color: dark ? AppColors.whatsApp : AppColors.white,
          ),
          label: Text(_label.toUpperCase()),
          style: ElevatedButton.styleFrom(
            backgroundColor: dark ? AppColors.steel : AppColors.whatsAppDark,
            foregroundColor: AppColors.white,
            elevation: 0,
            shape: const RoundedRectangleBorder(),
            padding: EdgeInsets.symmetric(
              horizontal: dark ? 20 : 28,
              vertical: dark ? 16 : 20,
            ),
            textStyle: AppText.label(size: dark ? 14 : 15, letterSpacing: 1.4),
          ).copyWith(
            backgroundColor: WidgetStateProperty.resolveWith((states) {
              final hovered = states.contains(WidgetState.hovered);
              if (dark) {
                return hovered ? AppColors.steelDark : AppColors.steel;
              }
              return hovered ? AppColors.steelDark : AppColors.whatsAppDark;
            }),
          ),
        );
        return Tooltip(
          message: _tooltip,
          child: expand
              ? SizedBox(width: double.infinity, child: button)
              : button,
        );
    }
  }
}
