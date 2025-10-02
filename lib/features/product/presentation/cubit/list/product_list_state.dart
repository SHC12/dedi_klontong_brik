part of 'product_list_cubit.dart';

class ProductListState extends Equatable {
  final bool loading;
  final bool loadingMore;
  final List<Product> products;
  final String? error;

  final bool hasMore;
  final int page;
  final int pageSize;
  final String search;

  const ProductListState({
    required this.loading,
    required this.loadingMore,
    required this.products,
    required this.error,
    required this.hasMore,
    required this.page,
    required this.pageSize,
    required this.search,
  });

  factory ProductListState.initial({int pageSize = 10}) => ProductListState(
    loading: true,
    loadingMore: false,
    products: const [],
    error: null,
    hasMore: false,
    page: 0,
    pageSize: pageSize,
    search: '',
  );

  ProductListState copyWith({
    bool? loading,
    bool? loadingMore,
    List<Product>? products,
    String? error,
    bool? hasMore,
    int? page,
    int? pageSize,
    String? search,
  }) {
    return ProductListState(
      loading: loading ?? this.loading,
      loadingMore: loadingMore ?? this.loadingMore,
      products: products ?? this.products,
      error: error,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      search: search ?? this.search,
    );
  }

  @override
  List<Object?> get props => [loading, loadingMore, products, error, hasMore, page, pageSize, search];
}
