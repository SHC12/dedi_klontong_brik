import 'package:hive/hive.dart';
import '../../../product/domain/entities/product.dart';

part 'product_cache.g.dart';

@HiveType(typeId: 11)
class ProductCache {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String sku;
  @HiveField(3)
  final double price;
  @HiveField(4)
  final int stock;
  @HiveField(5)
  final String? description;
  @HiveField(6)
  final bool isDeleted;
  @HiveField(7)
  final String? imageName;
  @HiveField(8)
  final String categoryId;
  @HiveField(9)
  final String categoryName;
  @HiveField(10)
  final DateTime? createdAt;
  @HiveField(11)
  final String? createdBy;
  @HiveField(12)
  final DateTime? updatedAt;
  @HiveField(13)
  final String? updatedBy;

  const ProductCache({
    required this.id,
    required this.name,
    required this.sku,
    required this.price,
    required this.stock,
    this.description,
    required this.isDeleted,
    required this.categoryId,
    required this.categoryName,
    this.imageName,
    this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
  });

  Product toEntity() => Product(
    id: id,
    name: name,
    sku: sku,
    price: price,
    stock: stock,
    description: description,
    isDeleted: isDeleted,
    categoryId: categoryId,
    categoryName: categoryName.isNotEmpty ? categoryName : 'Lainnya',
    imageName: imageName,
    createdAt: createdAt,
    createdBy: createdBy,
    updatedAt: updatedAt,
    updatedBy: updatedBy,
  );

  static ProductCache fromEntity(Product p) => ProductCache(
    id: p.id ?? '',
    name: p.name,
    sku: p.sku,
    price: p.price,
    stock: p.stock,
    description: p.description,
    isDeleted: p.isDeleted,
    categoryId: p.categoryId,
    categoryName: p.categoryName,
    imageName: p.imageName,
    createdAt: p.createdAt,
    createdBy: p.createdBy,
    updatedAt: p.updatedAt,
    updatedBy: p.updatedBy,
  );

  ProductCache copyWith({
    String? id,
    String? name,
    String? sku,
    double? price,
    int? stock,
    String? description,
    bool? isDeleted,
    String? categoryId,
    String? categoryName,
    String? imageName,
    DateTime? createdAt,
    String? createdBy,
    DateTime? updatedAt,
    String? updatedBy,
  }) {
    return ProductCache(
      id: id ?? this.id,
      name: name ?? this.name,
      sku: sku ?? this.sku,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      description: description ?? this.description,
      isDeleted: isDeleted ?? this.isDeleted,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      imageName: imageName ?? this.imageName,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }
}
