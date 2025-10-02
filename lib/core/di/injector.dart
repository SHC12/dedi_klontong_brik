import 'package:dedi_klontong_brik/core/local/hive_manager.dart';
import 'package:dedi_klontong_brik/core/network/interceptors.dart';
import 'package:dedi_klontong_brik/features/product/data/datasources/product_local_data_source.dart';
import 'package:dedi_klontong_brik/features/product/data/datasources/product_remote_data_source.dart';
import 'package:dedi_klontong_brik/features/product/data/models/product_cache.dart';
import 'package:dedi_klontong_brik/features/product/data/repositories/product_repository_impl.dart';
import 'package:dedi_klontong_brik/features/product/domain/repositories/product_repository.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> initDI() async {
  sl.registerLazySingleton<Dio>(() {
    final dioClient = DioClient(
      interceptors: [
        AppInterceptors(),
        LogInterceptor(
          request: true,
          requestBody: true,
          responseBody: true,
          error: true,
          responseHeader: false,
          requestHeader: false,
        ),
      ],
    );
    return dioClient.instance;
  });

  // Hive
  sl.registerLazySingleton<Box<ProductCache>>(() => HiveManager.productsBox);

  // Local data sources
  sl.registerLazySingleton<ProductLocalDataSource>(() => ProductLocalDataSource(sl()));

  // DataSources
  sl.registerLazySingleton<ProductRemoteDataSource>(() => ProductRemoteDataSource(sl()));

  // Repositories
  sl.registerLazySingleton<ProductRepository>(() => ProductRepositoryImpl(sl(), sl()));
}
