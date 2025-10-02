import 'package:dedi_klontong_brik/features/product/domain/entities/product.dart';
import 'package:dedi_klontong_brik/features/product/domain/repositories/product_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_mutation_state.dart';

class ProductMutationCubit extends Cubit<ProductMutationState> {
  final ProductRepository repo;
  ProductMutationCubit(this.repo) : super(const ProductMutationState.idle());

  Future<void> create(Product p) async {
    emit(const ProductMutationState.loading());
    try {
      final created = await repo.addProduct(p);
      emit(ProductMutationState.success(created));
    } catch (e) {
      emit(ProductMutationState.error(e.toString()));
    }
  }

  Future<void> update(Product p) async {
    emit(const ProductMutationState.loading());
    try {
      final updated = await repo.updateProduct(p);
      emit(ProductMutationState.success(updated));
    } catch (e) {
      emit(ProductMutationState.error(e.toString()));
    }
  }
}
