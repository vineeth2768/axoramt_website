import '../demo_data/demo_products.dart';
import '../models/product.dart';

/// Abstraction over where products come from, so a REST/CMS implementation
/// can replace the demo data without touching providers or UI.
abstract class ProductRepository {
  Future<List<Product>> fetchProducts();
}

class DemoProductRepository implements ProductRepository {
  const DemoProductRepository();

  @override
  Future<List<Product>> fetchProducts() async {
    // Simulates network latency so loading states are exercised.
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return List<Product>.unmodifiable(demoProducts);
  }
}
