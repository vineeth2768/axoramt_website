import 'package:flutter/foundation.dart';

import '../data/models/product.dart';
import '../data/repositories/product_repository.dart';
import 'load_status.dart';

export 'load_status.dart';

/// Owns the product catalogue and the Products page search/filter state.
class ProductProvider extends ChangeNotifier {
  ProductProvider(this._repository);

  final ProductRepository _repository;

  LoadStatus _status = LoadStatus.initial;
  String? _errorMessage;
  List<Product> _products = const [];

  String _searchQuery = '';
  String? _categoryFilter; // null = all categories
  Availability? _availabilityFilter; // null = any availability
  List<Product>? _filteredCache;

  LoadStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isLoading =>
      _status == LoadStatus.loading || _status == LoadStatus.initial;
  bool get hasError => _status == LoadStatus.error;

  List<Product> get products => _products;
  String get searchQuery => _searchQuery;
  String? get categoryFilter => _categoryFilter;
  Availability? get availabilityFilter => _availabilityFilter;
  bool get hasActiveFilters =>
      _searchQuery.isNotEmpty ||
      _categoryFilter != null ||
      _availabilityFilter != null;

  List<Product> get featuredProducts =>
      _products.where((p) => p.isFeatured).toList(growable: false);

  /// Products after search, category and availability filters (cached).
  List<Product> get filteredProducts => _filteredCache ??= applyFilters(
        _products,
        query: _searchQuery,
        categoryId: _categoryFilter,
        availability: _availabilityFilter,
      );

  Future<void> loadProducts({bool force = false}) async {
    if (_status == LoadStatus.loading) return;
    if (_status == LoadStatus.loaded && !force) return;
    _status = LoadStatus.loading;
    _errorMessage = null;
    notifyListeners();
    try {
      _products = await _repository.fetchProducts();
      _status = LoadStatus.loaded;
    } on Exception {
      _status = LoadStatus.error;
      _errorMessage =
          'We could not load the product catalogue. Please try again.';
    }
    _invalidate();
    notifyListeners();
  }

  Product? getProductById(String id) {
    final key = id.toLowerCase();
    for (final p in _products) {
      if (p.id == key) return p;
    }
    return null;
  }

  List<Product> productsByCategory(String categoryId) => _products
      .where((p) => p.categoryId == categoryId)
      .toList(growable: false);

  /// Same-category products first, then featured products, excluding [product].
  List<Product> relatedProducts(Product product, {int limit = 4}) {
    final sameCategory = _products
        .where((p) => p.categoryId == product.categoryId && p != product);
    final others =
        _products.where((p) => p.categoryId != product.categoryId && p.isFeatured);
    return [...sameCategory, ...others].take(limit).toList(growable: false);
  }

  void search(String query) {
    final q = query.trim();
    if (q == _searchQuery) return;
    _searchQuery = q;
    _invalidate();
    notifyListeners();
  }

  void filterByCategory(String? categoryId) {
    if (categoryId == _categoryFilter) return;
    _categoryFilter = categoryId;
    _invalidate();
    notifyListeners();
  }

  void filterByAvailability(Availability? availability) {
    if (availability == _availabilityFilter) return;
    _availabilityFilter = availability;
    _invalidate();
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _categoryFilter = null;
    _availabilityFilter = null;
    _invalidate();
    notifyListeners();
  }

  void _invalidate() => _filteredCache = null;

  /// Pure filtering function – shared with [CategoryProvider] and testable.
  static List<Product> applyFilters(
    List<Product> source, {
    String query = '',
    String? categoryId,
    Availability? availability,
  }) {
    final terms = query
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((t) => t.isNotEmpty)
        .toList();
    return source.where((p) {
      if (categoryId != null && p.categoryId != categoryId) return false;
      if (availability != null && p.availability != availability) {
        return false;
      }
      if (terms.isEmpty) return true;
      final text = p.searchText;
      return terms.every(text.contains);
    }).toList(growable: false);
  }
}
