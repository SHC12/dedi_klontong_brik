import 'package:dedi_klontong_brik/features/product/domain/entities/product_categories.dart';

import '../../domain/entities/product.dart';

DateTime? _parseDate(dynamic v) {
  if (v == null) return null;
  try {
    return DateTime.parse(v.toString());
  } catch (_) {
    return null;
  }
}

class ProductModel extends Product {
  const ProductModel({
    super.id,
    required super.name,
    required super.sku,
    required super.price,
    required super.stock,
    super.description,
    super.isDeleted = false,
    required super.categoryId,
    required super.categoryName,
    super.imageName,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final catName = (json['categoryName'] as String?) ?? 'Lainnya';
    final catId = (json['categoryId'] as String?) ?? ProductCategories.byName(catName).id;

    return ProductModel(
      id: json['_id'] as String?,
      name: (json['name'] ?? '') as String,
      sku: (json['sku'] ?? '') as String,
      price: (json['price'] is num) ? (json['price'] as num).toDouble() : double.tryParse('${json['price']}') ?? 0,
      stock: (json['stock'] is num) ? (json['stock'] as num).toInt() : int.tryParse('${json['stock']}') ?? 0,
      description: json['description'] as String?,
      isDeleted: json['isDeleted'] == true,
      categoryId: catId,
      categoryName: catName,
      imageName: json['imageName'] as String?,
      createdAt: _parseDate(json['created_at']),
      createdBy: json['created_by'] as String?,
      updatedAt: _parseDate(json['updated_at']),
      updatedBy: json['updated_by'] as String?,
    );
  }

  Map<String, dynamic> toJson({bool forUpdate = false}) {
    final map = <String, dynamic>{
      'name': name,
      'sku': sku,
      'price': price,
      'stock': stock,
      'description': description,
      'isDeleted': isDeleted,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'category': categoryName,
      'imageName': imageName,
      'created_at': createdAt?.toUtc().toIso8601String(),

      'created_by': createdBy,
      'updated_at': updatedAt?.toUtc().toIso8601String(),
      'updated_by': updatedBy,
    };
    if (!forUpdate && id != null) {
      map.remove('_id');
    }
    return map;
  }
}
