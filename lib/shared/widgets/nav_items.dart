import '../../core/routes/route_names.dart';

class NavItem {
  const NavItem(this.label, this.routeName, this.path);

  final String label;
  final String routeName;
  final String path;

  /// Compact label for the header ("About Us" → "About").
  String get shortLabel => switch (path) {
        RoutePaths.about => 'About',
        RoutePaths.services => 'Services',
        _ => label,
      };

  /// Whether [currentPath] belongs to this section.
  bool isActive(String currentPath) {
    if (path == RoutePaths.home) return currentPath == RoutePaths.home;
    if (path == RoutePaths.products) {
      return currentPath.startsWith(RoutePaths.products) ||
          currentPath.startsWith(RoutePaths.categories);
    }
    return currentPath.startsWith(path);
  }
}

const List<NavItem> navItems = [
  NavItem('Home', RouteNames.home, RoutePaths.home),
  NavItem('Products', RouteNames.products, RoutePaths.products),
  NavItem('About Us', RouteNames.about, RoutePaths.about),
  NavItem('Our Services', RouteNames.services, RoutePaths.services),
  NavItem('Contact', RouteNames.contact, RoutePaths.contact),
];
