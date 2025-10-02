import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String? id;
  final String name;
  final String sku;
  final double price;
  final int stock;
  final String? description;
  final bool isDeleted;
  final String categoryId;
  final String categoryName;
  final String? imageName;
  final DateTime? createdAt;
  final String? createdBy;
  final DateTime? updatedAt;
  final String? updatedBy;

  const Product({
    this.id,
    required this.name,
    required this.sku,
    required this.price,
    required this.stock,
    this.description,
    this.isDeleted = false,
    required this.categoryId,
    required this.categoryName,
    this.imageName,
    this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
  });

  Product copyWith({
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
    return Product(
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

  @override
  List<Object?> get props => [
    id,
    name,
    sku,
    price,
    stock,
    description,
    isDeleted,
    categoryId,
    categoryName,
    imageName,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
  ];
}
