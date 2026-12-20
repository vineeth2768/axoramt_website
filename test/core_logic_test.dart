import 'package:axoramt_website/core/services/whatsapp_service.dart';
import 'package:axoramt_website/core/utils/formatters.dart';
import 'package:axoramt_website/core/utils/validators.dart';
import 'package:axoramt_website/data/demo_data/demo_categories.dart';
import 'package:axoramt_website/data/demo_data/demo_products.dart';
import 'package:axoramt_website/data/models/product.dart';
import 'package:axoramt_website/providers/product_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WhatsAppService', () {
    const service = WhatsAppService(phoneNumber: '+00 000-000 0000');
    final mixer =
        demoProducts.firstWhere((p) => p.id == 'zentor-concrete-mixer');

    test('message contains the product name', () {
      final msg = service.generateMessage(mixer);
      expect(msg, contains('Hello, I am interested in your ${mixer.name}.'));
      expect(msg, contains('pricing and availability'));
    });

    test('url uses wa.me, digits-only number and encoded text', () {
      final url = service.generateWhatsAppUrl('Hello & welcome?');
      expect(url, startsWith('https://wa.me/000000000000?text='));
      expect(url, contains(Uri.encodeComponent('Hello & welcome?')));
      expect(url, isNot(contains(' ')));
    });
  });

  group('Catalogue data', () {
    test('has 4 ZENTOR products with unique ids and local asset images', () {
      expect(demoProducts.length, 4);
      final ids = demoProducts.map((p) => p.id).toSet();
      expect(ids.length, demoProducts.length);
      for (final p in demoProducts) {
        expect(p.imageId, startsWith('assets/images/products/'));
      }
    });

    test('every product belongs to a known category', () {
      final categoryIds = demoCategories.map((c) => c.id).toSet();
      for (final p in demoProducts) {
        expect(categoryIds, contains(p.categoryId), reason: p.id);
      }
    });

    test('all 4 products are featured', () {
      final featured = demoProducts.where((p) => p.isFeatured).length;
      expect(featured, 4);
    });
  });

  group('Filtering', () {
    test('search matches all terms, case-insensitive', () {
      final r = ProductProvider.applyFilters(demoProducts, query: 'ZENTOR xr750');
      expect(r.length, 1);
      expect(r.first.categoryId, 'compaction-equipment');
    });

    test('category + availability filters combine', () {
      final r = ProductProvider.applyFilters(
        demoProducts,
        categoryId: 'bar-bending-machinery',
        availability: Availability.inStock,
      );
      expect(r.length, 2);
      expect(
        r.every((p) =>
            p.categoryId == 'bar-bending-machinery' &&
            p.availability == Availability.inStock),
        isTrue,
      );
    });
  });

  group('Formatters & validators', () {
    test('Indian digit grouping', () {
      expect(Formatters.amount(12345678.5, symbol: '₹'), '₹1,23,45,678.50');
      expect(Formatters.amount(-25000, symbol: '₹'), '-₹25,000.00');
      expect(Formatters.amount(null), '—');
    });

    test('validators', () {
      expect(Validators.email('name@example.com'), isNull);
      expect(Validators.email('not-an-email'), isNotNull);
      expect(Validators.phone('+00 000 000 0000'), isNull);
      expect(Validators.phone('12'), isNotNull);
      expect(Validators.message('short'), isNotNull);
    });
  });
}
