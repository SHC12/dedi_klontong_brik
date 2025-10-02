// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_cache.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductCacheAdapter extends TypeAdapter<ProductCache> {
  @override
  final int typeId = 11;

  @override
  ProductCache read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductCache(
      id: fields[0] as String,
      name: fields[1] as String,
      sku: fields[2] as String,
      price: fields[3] as double,
      stock: fields[4] as int,
      description: fields[5] as String?,
      isDeleted: fields[6] as bool,
      categoryId: fields[8] as String,
      categoryName: fields[9] as String,
      imageName: fields[7] as String?,
      createdAt: fields[10] as DateTime?,
      createdBy: fields[11] as String?,
      updatedAt: fields[12] as DateTime?,
      updatedBy: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, ProductCache obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.sku)
      ..writeByte(3)
      ..write(obj.price)
      ..writeByte(4)
      ..write(obj.stock)
      ..writeByte(5)
      ..write(obj.description)
      ..writeByte(6)
      ..write(obj.isDeleted)
      ..writeByte(7)
      ..write(obj.imageName)
      ..writeByte(8)
      ..write(obj.categoryId)
      ..writeByte(9)
      ..write(obj.categoryName)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.createdBy)
      ..writeByte(12)
      ..write(obj.updatedAt)
      ..writeByte(13)
      ..write(obj.updatedBy);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductCacheAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
