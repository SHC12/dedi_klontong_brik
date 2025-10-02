import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts({String? search, bool forceRefresh});
  Future<Product> getDetail(String id, {bool forceRefresh});
  Future<Product> addProduct(Product product);
  Future<void> softDelete(String id);
  Future<Product> updateProduct(Product product);
}
