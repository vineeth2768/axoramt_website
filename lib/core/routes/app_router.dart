import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/about/pages/about_page.dart';
import '../../features/categories/pages/category_details_page.dart';
import '../../features/contact/pages/contact_page.dart';
import '../../features/home/pages/home_page.dart';
import '../../features/products/pages/product_details_page.dart';
import '../../features/products/pages/products_page.dart';
import '../../features/services/pages/services_page.dart';
import '../../shared/layouts/site_shell.dart';
import '../../shared/widgets/not_found_page.dart';
import 'route_names.dart';

class AppRouter {
  AppRouter._();

  static GoRouter create() {
    return GoRouter(
      initialLocation: RoutePaths.home,
      debugLogDiagnostics: false,
      errorBuilder: (context, state) => SiteShell(
        currentPath: state.uri.path,
        child: const NotFoundPage(),
      ),
      routes: [
        ShellRoute(
          builder: (context, state, child) => SiteShell(
            currentPath: state.uri.path,
            child: child,
          ),
          routes: [
            GoRoute(
              name: RouteNames.home,
              path: RoutePaths.home,
              pageBuilder: (context, state) =>
                  _fade(state, const HomePage()),
            ),
            GoRoute(
              name: RouteNames.products,
              path: RoutePaths.products,
              pageBuilder: (context, state) =>
                  _fade(state, const ProductsPage()),
              routes: [
                GoRoute(
                  name: RouteNames.productDetails,
                  path: ':id',
                  pageBuilder: (context, state) => _fade(
                    state,
                    ProductDetailsPage(
                      productId: state.pathParameters['id'] ?? '',
                    ),
                  ),
                ),
              ],
            ),
            GoRoute(
              path: RoutePaths.categories,
              pageBuilder: (context, state) =>
                  _fade(state, const ProductsPage()),
              // /categories on its own has no page: send it to the catalogue,
              // but leave /categories/:categoryId untouched.
              redirect: (context, state) {
                final path = state.uri.path;
                final trimmed = path.endsWith('/') && path.length > 1
                    ? path.substring(0, path.length - 1)
                    : path;
                return trimmed == RoutePaths.categories
                    ? RoutePaths.products
                    : null;
              },
              routes: [
                GoRoute(
                  name: RouteNames.categoryDetails,
                  path: ':categoryId',
                  pageBuilder: (context, state) => _fade(
                    state,
                    CategoryDetailsPage(
                      categoryId: state.pathParameters['categoryId'] ?? '',
                    ),
                  ),
                ),
              ],
            ),
            GoRoute(
              name: RouteNames.about,
              path: RoutePaths.about,
              pageBuilder: (context, state) =>
                  _fade(state, const AboutPage()),
            ),
            GoRoute(
              name: RouteNames.services,
              path: RoutePaths.services,
              pageBuilder: (context, state) =>
                  _fade(state, const ServicesPage()),
            ),
            GoRoute(
              name: RouteNames.contact,
              path: RoutePaths.contact,
              pageBuilder: (context, state) =>
                  _fade(state, const ContactPage()),
            ),
          ],
        ),
      ],
    );
  }

  /// Subtle fade + slight rise between pages.
  static CustomTransitionPage<void> _fade(GoRouterState state, Widget child) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 200),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved =
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.015),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}
