class ProductCategory {
  final String id;
  final String name;
  const ProductCategory(this.id, this.name);
}

class ProductCategories {
  static const ProductCategory other = ProductCategory('lainnya', 'Lainnya');

  static const List<ProductCategory> all = <ProductCategory>[
    ProductCategory('makanan', 'Makanan'),
    ProductCategory('minuman', 'Minuman'),
    ProductCategory('bahan-masakan', 'Bahan Masakan'),
    ProductCategory('ibu-anak', 'Ibu & Anak'),
    ProductCategory('kesehatan-kebersihan', 'Kesehatan Kebersihan'),
    ProductCategory('perawatan-diri', 'Perawatan Diri'),
    other,
  ];

  static ProductCategory byId(String? id) {
    if (id == null) return other;
    return all.firstWhere((c) => c.id == id, orElse: () => other);
  }

  static ProductCategory byName(String? name) {
    if (name == null) return other;
    return all.firstWhere((c) => c.name.toLowerCase() == name.toLowerCase(), orElse: () => other);
  }
}
