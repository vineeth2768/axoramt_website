import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/whatsapp_enquiry_button.dart';
import '../widgets/nav_bar.dart';
import '../widgets/site_menu.dart';

/// Persistent frame around every page: fixed header, the vertical rail line,
/// the drop-down menu and a floating WhatsApp button.
class SiteShell extends StatefulWidget {
  const SiteShell({super.key, required this.currentPath, required this.child});

  final String currentPath;
  final Widget child;

  @override
  State<SiteShell> createState() => _SiteShellState();
}

class _SiteShellState extends State<SiteShell> {
  bool _menuOpen = false;

  void _setMenu(bool open) {
    if (_menuOpen != open) setState(() => _menuOpen = open);
  }

  @override
  void didUpdateWidget(covariant SiteShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentPath != widget.currentPath) _menuOpen = false;
  }

  @override
  Widget build(BuildContext context) {
    final rail = Responsive.rail(context);
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () => _setMenu(false),
      },
      child: Scaffold(
        body: Column(
          children: [
            NavBar(
              currentPath: widget.currentPath,
              menuOpen: _menuOpen,
              onMenuPressed: () => _setMenu(!_menuOpen),
            ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ExcludeSemantics(excluding: _menuOpen, child: widget.child),
                  if (rail > 0)
                    Positioned(
                      left: rail,
                      top: 0,
                      bottom: 0,
                      width: 1,
                      child: const IgnorePointer(
                        child: ColoredBox(color: AppColors.railLine),
                      ),
                    ),
                  if (_menuOpen) ...[
                    GestureDetector(
                      onTap: () => _setMenu(false),
                      child: ColoredBox(
                        color: AppColors.steelDeep.withValues(alpha: 0.6),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topCenter,
                      child: Focus(
                        autofocus: true,
                        child: _DropIn(
                          child: SiteMenu(
                            currentPath: widget.currentPath,
                            onClose: () => _setMenu(false),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: _menuOpen
            ? null
            : const WhatsAppEnquiryButton(
                style: WhatsAppButtonStyle.icon,
                iconSize: 58,
              ),
      ),
    );
  }
}

/// Reveals the menu downwards from the header.
class _DropIn extends StatelessWidget {
  const _DropIn({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, t, child) => ClipRect(
        child: Align(
          alignment: Alignment.bottomCenter,
          heightFactor: t,
          child: child,
        ),
      ),
    );
  }
}
