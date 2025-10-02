import 'package:dedi_klontong_brik/features/product/domain/entities/product.dart';
import 'package:dedi_klontong_brik/features/product/domain/repositories/product_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_detail_state.dart';

class ProductDetailCubit extends Cubit<ProductDetailState> {
  final ProductRepository repo;
  ProductDetailCubit(this.repo) : super(const ProductDetailState.loading());

  Future<void> load(String id, {bool forceRefresh = false}) async {
    emit(const ProductDetailState.loading());
    try {
      final p = await repo.getDetail(id, forceRefresh: forceRefresh);
      emit(ProductDetailState.loaded(p));
    } catch (e) {
      emit(ProductDetailState.error(e.toString()));
    }
  }

  void setLocal(Product p) => emit(ProductDetailState.loaded(p));
}
