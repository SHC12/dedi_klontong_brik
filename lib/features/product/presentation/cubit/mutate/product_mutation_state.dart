part of 'product_mutation_cubit.dart';

class ProductMutationState extends Equatable {
  final bool loading;
  final Product? data;
  final String? error;

  const ProductMutationState({this.loading = false, this.data, this.error});

  const ProductMutationState._({required this.loading, this.data, this.error});
  const ProductMutationState.idle() : this._(loading: false);
  const ProductMutationState.loading() : this._(loading: true);
  const ProductMutationState.success(Product p) : this._(loading: false, data: p);
  const ProductMutationState.error(String e) : this._(loading: false, error: e);

  factory ProductMutationState.fail(String message) => ProductMutationState(loading: false, error: message);

  @override
  List<Object?> get props => [loading, data, error];
}
