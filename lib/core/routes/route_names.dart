/// Route names and paths in one place – never hard-code them in widgets.
class RouteNames {
  RouteNames._();

  static const String home = 'home';
  static const String products = 'products';
  static const String productDetails = 'productDetails';
  static const String categoryDetails = 'categoryDetails';
  static const String about = 'about';
  static const String services = 'services';
  static const String contact = 'contact';
}

class RoutePaths {
  RoutePaths._();

  static const String home = '/';
  static const String products = '/products';
  static const String categories = '/categories';
  static const String about = '/about';
  static const String services = '/services';
  static const String contact = '/contact';

  static String product(String id) => '/products/$id';
  static String category(String id) => '/categories/$id';
}
