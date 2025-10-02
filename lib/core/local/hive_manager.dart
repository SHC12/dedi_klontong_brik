import 'package:dedi_klontong_brik/features/product/data/models/product_cache.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveManager {
  static const productsBoxName = 'products_box';
  static const salesBoxName = 'sales_box';

  static Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(ProductCacheAdapter().typeId)) {
      Hive.registerAdapter(ProductCacheAdapter());
    }
    await Future.wait([Hive.openBox<ProductCache>(productsBoxName)]);
  }

  static Box<ProductCache> get productsBox => Hive.box<ProductCache>(productsBoxName);
}
