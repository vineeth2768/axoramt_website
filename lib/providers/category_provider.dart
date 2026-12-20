import 'package:flutter/foundation.dart';

import '../data/models/category.dart';
import '../data/models/product.dart';
import '../data/repositories/category_repository.dart';
import 'load_status.dart';
import 'product_provider.dart';

/// Owns categories, the selected category and the Category page filters.
/// Receives the product list from [ProductProvider] through a proxy provider.
class CategoryProvider extends ChangeNotifier {
  CategoryProvider(this._repository);

  final CategoryRepository _repository;

  LoadStatus _status = LoadStatus.initial;
  String? _errorMessage;
  List<ProductCategory> _categories = const [];
  List<Product> _products = const [];

  String? _selectedCategoryId;
  String _searchQuery = '';
  Availability? _availabilityFilter;

  LoadStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isLoading =>
      _status == LoadStatus.loading || _status == LoadStatus.initial;
  List<ProductCategory> get categories => _categories;
  List<ProductCategory> get majorDivisions =>
      _categories.where((c) => c.isMajorDivision).toList(growable: false);

  String? get selectedCategoryId => _selectedCategoryId;
  ProductCategory? get selectedCategory =>
      _selectedCategoryId == null ? null : getCategoryById(_selectedCategoryId!);
  String get searchQuery => _searchQuery;
  Availability? get availabilityFilter => _availabilityFilter;

  Future<void> loadCategories() async {
    if (_status == LoadStatus.loading || _status == LoadStatus.loaded) return;
    _status = LoadStatus.loading;
    notifyListeners();
    try {
      _categories = await _repository.fetchCategories();
      _status = LoadStatus.loaded;
    } on Exception {
      _status = LoadStatus.error;
      _errorMessage = 'We could not load product categories.';
    }
    notifyListeners();
  }

  /// Called by the proxy provider whenever the catalogue changes. It does
  /// not notify: it runs while the widget tree is building, and every page
  /// that shows products also listens to [ProductProvider].
  void updateProducts(List<Product> products) {
    _products = products;
  }

  ProductCategory? getCategoryById(String id) {
    final key = id.toLowerCase();
    for (final c in _categories) {
      if (c.id == key) return c;
    }
    return null;
  }

  String categoryName(String id) => getCategoryById(id)?.name ?? '';

  List<Product> getProductsByCategory(String categoryId) => _products
      .where((p) => p.categoryId == categoryId)
      .toList(growable: false);

  int productCount(String categoryId) =>
      _products.where((p) => p.categoryId == categoryId).length;

  /// Products of [categoryId] after the Category page's search/availability.
  List<Product> filteredProductsFor(String categoryId) =>
      ProductProvider.applyFilters(
        _products,
        query: _searchQuery,
        categoryId: categoryId,
        availability: _availabilityFilter,
      );

  /// Selecting a different category resets its search and filters.
  void selectCategory(String? categoryId) {
    if (categoryId == _selectedCategoryId) return;
    _selectedCategoryId = categoryId;
    _searchQuery = '';
    _availabilityFilter = null;
    notifyListeners();
  }

  void search(String query) {
    final q = query.trim();
    if (q == _searchQuery) return;
    _searchQuery = q;
    notifyListeners();
  }

  void filterByAvailability(Availability? availability) {
    if (availability == _availabilityFilter) return;
    _availabilityFilter = availability;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _availabilityFilter = null;
    notifyListeners();
  }
}
