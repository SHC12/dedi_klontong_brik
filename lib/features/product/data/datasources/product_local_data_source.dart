import 'package:hive/hive.dart';
import '../models/product_cache.dart';

class ProductLocalDataSource {
  final Box<ProductCache> box;
  ProductLocalDataSource(this.box);

  Future<List<ProductCache>> getAll() async {
    return box.values.toList();
  }

  Future<ProductCache?> getById(String id) async {
    return box.get(id);
  }

  Future<void> upsert(ProductCache item) async {
    await box.put(item.id, item);
  }

  Future<void> upsertMany(List<ProductCache> items) async {
    await box.putAll({for (final i in items) i.id: i});
  }

  Future<void> markDeleted(String id) async {
    final cur = box.get(id);
    if (cur != null) {
      await box.put(id, cur.copyWith(isDeleted: true));
    }
  }

  Future<void> clear() => box.clear();
}
