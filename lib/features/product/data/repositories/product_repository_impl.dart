import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';
import '../datasources/product_local_data_source.dart';
import '../models/product_model.dart';
import '../models/product_cache.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remote;
  final ProductLocalDataSource local;
  ProductRepositoryImpl(this.remote, this.local);

  @override
  Future<List<Product>> getProducts({String? search, bool forceRefresh = false}) async {
    var products = (await local.getAll()).where((c) => c.isDeleted != true).map((c) => c.toEntity()).toList();

    if (products.isEmpty || forceRefresh) {
      final remoteProducts = await remote.getAll();
      await local.upsertMany(
        remoteProducts
            .where((m) => m.id != null)
            .map(
              (m) => ProductCache(
                id: m.id!,
                name: m.name,
                sku: m.sku,
                price: m.price,
                stock: m.stock,
                description: m.description,
                isDeleted: m.isDeleted,
                categoryId: m.categoryId,
                categoryName: m.categoryName,
                imageName: m.imageName,
                createdAt: m.createdAt,
                createdBy: m.createdBy,
                updatedAt: m.updatedAt,
                updatedBy: m.updatedBy,
              ),
            )
            .toList(),
      );
      products = (await local.getAll()).where((c) => c.isDeleted != true).map((c) => c.toEntity()).toList();
    }

    if (search != null && search.trim().isNotEmpty) {
      final q = search.toLowerCase();
      products = products.where((p) => p.name.toLowerCase().contains(q) || p.sku.toLowerCase().contains(q)).toList();
    }
    DateTime standartUtc(DateTime d) => d.isUtc ? d.toLocal() : d;
    DateTime compareDate(Product p) => p.updatedAt != null
        ? standartUtc(p.updatedAt!)
        : p.createdAt != null
        ? standartUtc(p.createdAt!)
        : DateTime.fromMillisecondsSinceEpoch(0);

    products.sort((a, b) => compareDate(b).compareTo(compareDate(a)));
    return products;
  }

  @override
  Future<Product> getDetail(String id, {bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = await local.getById(id);
      if (cached != null) return cached.toEntity();
    }
    final remoteProduct = await remote.getById(id);
    if (remoteProduct.id != null) {
      await local.upsert(
        ProductCache(
          id: remoteProduct.id!,
          name: remoteProduct.name,
          sku: remoteProduct.sku,
          price: remoteProduct.price,
          stock: remoteProduct.stock,
          description: remoteProduct.description,
          isDeleted: remoteProduct.isDeleted,
          categoryId: remoteProduct.categoryId,
          categoryName: remoteProduct.categoryName,
          imageName: remoteProduct.imageName,
          createdAt: remoteProduct.createdAt,
          createdBy: remoteProduct.createdBy,
          updatedAt: remoteProduct.updatedAt,
          updatedBy: remoteProduct.updatedBy,
        ),
      );
    }
    final cached = await local.getById(id);
    if (cached != null) return cached.toEntity();
    return Product(
      id: remoteProduct.id,
      name: remoteProduct.name,
      sku: remoteProduct.sku,
      price: remoteProduct.price,
      stock: remoteProduct.stock,
      description: remoteProduct.description,
      isDeleted: remoteProduct.isDeleted,
      categoryId: remoteProduct.categoryId,
      categoryName: remoteProduct.categoryName,
      imageName: remoteProduct.imageName,
      createdAt: remoteProduct.createdAt,
      createdBy: remoteProduct.createdBy,
      updatedAt: remoteProduct.updatedAt,
      updatedBy: remoteProduct.updatedBy,
    );
  }

  @override
  Future<Product> addProduct(Product product) async {
    final now = DateTime.now();
    final model = ProductModel(
      name: product.name,
      sku: product.sku,
      price: product.price,
      stock: product.stock,
      description: product.description,
      isDeleted: false,
      categoryId: product.categoryId,
      categoryName: product.categoryName,
      imageName: product.imageName,
      createdAt: product.createdAt ?? now,
      createdBy: product.createdBy ?? 'user',
      updatedAt: product.updatedAt,
      updatedBy: product.updatedBy,
    );
    final created = await remote.create(model);

    if (created.id != null) {
      await local.upsert(
        ProductCache(
          id: created.id!,
          name: created.name,
          sku: created.sku,
          price: created.price,
          stock: created.stock,
          description: created.description,
          isDeleted: created.isDeleted,
          categoryId: created.categoryId,
          categoryName: created.categoryName,
          imageName: created.imageName,
          createdAt: created.createdAt ?? now,
          createdBy: created.createdBy ?? 'user',
          updatedAt: created.updatedAt,
          updatedBy: created.updatedBy,
        ),
      );
    }
    return created;
  }

  @override
  Future<void> softDelete(String id) async {
    await remote.softDelete(id);
    await local.markDeleted(id);
  }

  @override
  Future<Product> updateProduct(Product product) async {
    final now = DateTime.now();
    final updated = await remote.update(
      ProductModel(
        id: product.id,
        name: product.name,
        sku: product.sku,
        price: product.price,
        stock: product.stock,
        description: product.description,
        isDeleted: product.isDeleted,
        categoryId: product.categoryId,
        categoryName: product.categoryName,
        imageName: product.imageName,
        createdAt: product.createdAt,
        createdBy: product.createdBy ?? 'user',
        updatedAt: now,
        updatedBy: product.updatedBy ?? 'user',
      ),
    );

    if (updated.id != null) {
      await local.upsert(
        ProductCache(
          id: updated.id!,
          name: updated.name,
          sku: updated.sku,
          price: updated.price,
          stock: updated.stock,
          description: updated.description,
          isDeleted: updated.isDeleted,
          categoryId: updated.categoryId,
          categoryName: updated.categoryName,
          imageName: updated.imageName,
          createdAt: updated.createdAt,
          createdBy: updated.createdBy,
          updatedAt: updated.updatedAt,
          updatedBy: updated.updatedBy,
        ),
      );
    }
    return updated;
  }
}
