import '../models/category.dart';

/// ZENTOR product categories.
const List<ProductCategory> demoCategories = [
  ProductCategory(
    id: 'bar-bending-machinery',
    name: 'Bar Bending Machinery',
    tagline: 'Precision rebar & stirrup bending for every site',
    description:
        'ZENTOR bar benders and automatic stirrup bending machines engineered '
        'for fast, repeatable bends, heavy-duty site operation and clean '
        'operator control.',
    imageId: 'assets/images/products/zentor_bar_bender.jpg',
    isMajorDivision: true,
  ),
  ProductCategory(
    id: 'concrete-machinery',
    name: 'Concrete Machinery',
    tagline: 'Reliable mixing on site',
    description:
        'ZENTOR portable drum concrete mixers built for consistent batching, '
        'smooth tilting and easy transport around job sites.',
    imageId: 'assets/images/products/zentor_concrete_mixer.jpg',
    isMajorDivision: true,
  ),
  ProductCategory(
    id: 'compaction-equipment',
    name: 'Compaction Equipment',
    tagline: 'High-frequency ground and asphalt compaction',
    description:
        'ZENTOR vibratory plate compactors powered by dependable 4-stroke '
        'engines for soil, gravel, pavers and trench compaction.',
    imageId: 'assets/images/products/zentor_plate_compactor.jpg',
    isMajorDivision: true,
  ),
];
