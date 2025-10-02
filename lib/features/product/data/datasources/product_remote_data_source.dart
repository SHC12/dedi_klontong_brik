import 'package:dio/dio.dart';
import '../../../../core/config/env.dart';
import '../../../../core/error/failure.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final Dio dio;
  ProductRemoteDataSource(this.dio);

  String get base => Env.resourceUrl(Env.productsResource);

  Future<List<ProductModel>> getAll() async {
    try {
      final res = await dio.get(base);
      final data = (res.data as List).cast<Map<String, dynamic>>();
      return data.map(ProductModel.fromJson).toList();
    } on DioException catch (e) {
      throw Failure(e.message ?? 'Network error', code: e.response?.statusCode);
    }
  }

  Future<ProductModel> getById(String id) async {
    try {
      final res = await dio.get('$base/$id');
      return ProductModel.fromJson(res.data);
    } on DioException catch (e) {
      throw Failure(e.message ?? 'Network error', code: e.response?.statusCode);
    }
  }

  Future<ProductModel> create(ProductModel model) async {
    try {
      final res = await dio.post(base, data: model.toJson());
      return ProductModel.fromJson(res.data);
    } on DioException catch (e) {
      throw Failure(e.message ?? 'Network error', code: e.response?.statusCode);
    }
  }

  Future<ProductModel> update(ProductModel model) async {
    if (model.id == null) throw Failure('Missing product id');
    try {
      await dio.put('$base/${model.id}', data: model.toJson(forUpdate: true));
      return getById(model.id!);
    } on DioException catch (e) {
      throw Failure(e.message ?? 'Network error', code: e.response?.statusCode);
    }
  }

  Future<void> softDelete(String id) async {
    try {
      final current = await getById(id);
      await dio.put(
        '$base/$id',
        data: {
          'name': current.name,
          'sku': current.sku,
          'price': current.price,
          'stock': current.stock,
          'description': current.description,
          'isDeleted': true,
          'categoryId': current.categoryId,
          'categoryName': current.categoryName,
          'category': current.categoryName,
          'imageName': current.imageName,
          'created_at': current.createdAt?.toIso8601String(),
          'created_by': current.createdBy,
          'updated_at': DateTime.now().toIso8601String(),
          'updated_by': current.updatedBy ?? 'user',
        },
      );
    } on DioException catch (e) {
      throw Failure(e.message ?? 'Network error', code: e.response?.statusCode);
    }
  }
}
