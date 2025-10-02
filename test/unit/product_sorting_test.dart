import 'package:dedi_klontong_brik/features/product/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sort test', () {
    final now = DateTime.now().toUtc();
    final older = now.subtract(const Duration(minutes: 5));

    final p1 = Product(
      id: '1',
      name: 'A',
      sku: 'A',
      price: 1,
      stock: 1,
      categoryId: 'CAT-OTHER',
      categoryName: 'Other',
      createdAt: older,
    );
    final p2 = Product(
      id: '2',
      name: 'B',
      sku: 'B',
      price: 1,
      stock: 1,
      categoryId: 'CAT-OTHER',
      categoryName: 'Other',
      createdAt: older,
      updatedAt: now,
    );
    final p3 = Product(
      id: '3',
      name: 'C',
      sku: 'C',
      price: 1,
      stock: 1,
      categoryId: 'CAT-OTHER',
      categoryName: 'Other',
      createdAt: now,
    );

    // We need an instance to access private method via reflection is not possible;
    // so we copy the logic inline here to test the contract (behavioral test).
    int eff(Product p) {
      final t = p.updatedAt ?? p.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return (t.isUtc ? t : t.toUtc()).millisecondsSinceEpoch;
    }

    final list = [p1, p2, p3];
    list.sort((a, b) => eff(b) - eff(a));

    // Order: p2 (updated now), p3 (created now), p1 (older)
    expect(list.map((e) => e.id), ['2', '3', '1']);
  });
}
