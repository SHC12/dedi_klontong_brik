part of 'product_detail_cubit.dart';

class ProductDetailState extends Equatable {
  final bool loading;
  final Product? data;
  final String? error;

  const ProductDetailState._({required this.loading, this.data, this.error});
  const ProductDetailState.loading() : this._(loading: true);
  const ProductDetailState.loaded(Product p) : this._(loading: false, data: p);
  const ProductDetailState.error(String e) : this._(loading: false, error: e);

  @override
  List<Object?> get props => [loading, data, error];
}
