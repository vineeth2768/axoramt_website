import 'package:flutter/foundation.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/formatters.dart';

enum Availability { inStock, onOrder, outOfStock }

extension AvailabilityX on Availability {
  String get label {
    switch (this) {
      case Availability.inStock:
        return 'In Stock';
      case Availability.onOrder:
        return 'Available on Order';
      case Availability.outOfStock:
        return 'Out of Stock';
    }
  }
}

@immutable
class ProductSpec {
  const ProductSpec(this.label, this.value);

  final String label;
  final String value;
}

@immutable
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.shortDescription,
    required this.description,
    required this.imageId,
    required this.specifications,
    required this.availability,
    this.price,
    this.isFeatured = false,
    this.highlights = const [],
  });

  /// URL-safe unique id, used in /products/:id.
  final String id;
  final String name;
  final String categoryId;
  final String shortDescription;
  final String description;

  /// Unsplash photo id – see `ImageUrls.unsplash`.
  final String imageId;
  final List<ProductSpec> specifications;
  final Availability availability;

  /// Optional. Null shows "Price on request".
  final double? price;
  final bool isFeatured;
  final List<String> highlights;

  String get priceLabel => price == null
      ? 'Price on request'
      : Formatters.amount(price, symbol: AppConstants.currencySymbol);

  /// Lower-cased text used by search.
  String get searchText =>
      '$id $name $shortDescription $categoryId'.toLowerCase();

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
