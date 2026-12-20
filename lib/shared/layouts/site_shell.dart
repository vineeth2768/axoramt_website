import 'package:flutter/material.dart';

import '../../core/widgets/whatsapp_enquiry_button.dart';
import '../widgets/mobile_menu.dart';
import '../widgets/nav_bar.dart';

/// Persistent frame around every page: fixed navigation bar, mobile drawer
/// and a floating WhatsApp button. Pages render below the nav bar.
class SiteShell extends StatelessWidget {
  const SiteShell({super.key, required this.currentPath, required this.child});

  final String currentPath;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final collapsed = MediaQuery.sizeOf(context).width < NavBar.collapseWidth;
    return Scaffold(
      endDrawer: collapsed ? MobileMenu(currentPath: currentPath) : null,
      body: Column(
        children: [
          NavBar(currentPath: currentPath),
          Expanded(child: child),
        ],
      ),
      floatingActionButton: const WhatsAppEnquiryButton(
        style: WhatsAppButtonStyle.icon,
        iconSize: 58,
      ),
    );
  }
}
