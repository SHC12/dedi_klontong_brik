import 'package:dedi_klontong_brik/features/product/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProductModel JSON', () {
    test('product model', () {
      final json = {
        '_id': 'abc123',
        'name': 'Coffee',
        'sku': 'SKU-1',
        'price': 15000,
        'stock': 3,
        'isDeleted': false,
        'categoryId': 'CAT-BEVERAGE',
        'categoryName': 'Beverage',
        'imageName': null,
        'description': 'Hot',
        'created_at': '2025-10-02T02:25:14.333461Z',
        'created_by': 'user',
        'updated_at': null,
        'updated_by': 'user',
      };

      final m = ProductModel.fromJson(json);
      expect(m.id, 'abc123');
      expect(m.name, 'Coffee');
      expect(m.sku, 'SKU-1');
      expect(m.price, 15000);
      expect(m.stock, 3);
      expect(m.isDeleted, false);
      expect(m.categoryId, 'CAT-BEVERAGE');
      expect(m.categoryName, 'Beverage');
      expect(m.description, 'Hot');
      expect(m.createdAt, isNotNull);
      expect(m.updatedAt, isNull);
    });

    test('toJson writes ISO 8601 UTC for dates', () {
      final created = DateTime(2025, 10, 2, 9, 30).toUtc();
      final m = ProductModel(
        id: 'abc',
        name: 'Tea',
        sku: 'T-1',
        price: 12000,
        stock: 5,
        categoryId: 'CAT-BEVERAGE',
        categoryName: 'Beverage',
        createdAt: created,
      );

      final map = m.toJson();
      expect(map['created_at'], isNotNull);
      expect(map['created_at'], contains('T'));
    });
  });
}
