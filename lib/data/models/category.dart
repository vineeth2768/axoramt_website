import 'package:flutter/foundation.dart';

@immutable
class ProductCategory {
  const ProductCategory({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.imageId,
    this.isMajorDivision = false,
  });

  /// URL-safe id, used in /categories/:categoryId.
  final String id;
  final String name;
  final String tagline;
  final String description;

  /// Unsplash photo id for the banner / division tile.
  final String imageId;

  /// Shown as one of the large divisions on the homepage.
  final bool isMajorDivision;

  @override
  bool operator ==(Object other) =>
      other is ProductCategory && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
