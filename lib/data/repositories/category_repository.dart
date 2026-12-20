import '../demo_data/demo_categories.dart';
import '../models/category.dart';

abstract class CategoryRepository {
  Future<List<ProductCategory>> fetchCategories();
}

class DemoCategoryRepository implements CategoryRepository {
  const DemoCategoryRepository();

  @override
  Future<List<ProductCategory>> fetchCategories() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return List<ProductCategory>.unmodifiable(demoCategories);
  }
}
