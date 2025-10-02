import 'package:dedi_klontong_brik/features/product/domain/entities/product.dart';
import 'package:dedi_klontong_brik/features/product/domain/repositories/product_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_list_state.dart';

class ProductListCubit extends Cubit<ProductListState> {
  final ProductRepository repo;
  ProductListCubit(this.repo) : super(ProductListState.initial());

  List<Product> all = [];

  List<Product> sortByNewest(Iterable<Product> src) {
    DateTime epoch = DateTime.fromMillisecondsSinceEpoch(0);

    DateTime standartUtc(Product p) {
      final t = p.updatedAt ?? p.createdAt ?? epoch;
      return t.isUtc ? t : t.toUtc();
    }

    int compareDate(Product a, Product b) {
      final dateA = standartUtc(a);
      final dateB = standartUtc(b);

      final primary = dateB.compareTo(dateA);
      if (primary != 0) return primary;

      final cleanDateA = a.id ?? '';
      final cleanDateB = b.id ?? '';
      return cleanDateB.compareTo(cleanDateA);
    }

    final list = List<Product>.from(src);
    list.sort(compareDate);
    return list;
  }

  Future<void> fetch({String? search, bool forceRefresh = false, int? pageSize}) async {
    final ps = pageSize ?? state.pageSize;
    emit(state.copyWith(loading: true, loadingMore: false, error: null, pageSize: ps));

    try {
      final query = (search ?? state.search).trim();
      final list = await repo.getProducts(search: query.isEmpty ? null : query, forceRefresh: forceRefresh);

      all = sortByNewest(list);
      final firstLen = all.length < ps ? all.length : ps;
      final firstPage = all.take(firstLen).toList();

      emit(
        state.copyWith(
          loading: false,
          products: firstPage,
          hasMore: firstLen < all.length,
          page: firstLen == 0 ? 0 : 1,
          search: query,
          error: null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString(), products: const [], hasMore: false, page: 0));
    }
  }

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;

    emit(state.copyWith(loadingMore: true));
    final nextPage = (state.page == 0) ? 1 : state.page + 1;
    final maxCount = nextPage * state.pageSize;
    final newLen = all.length < maxCount ? all.length : maxCount;
    final newItems = all.take(newLen).toList();

    emit(state.copyWith(loadingMore: false, products: newItems, page: nextPage, hasMore: newLen < all.length));
  }

  Future<void> softDelete(String id) async {
    try {
      await repo.softDelete(id);
      all.removeWhere((e) => e.id == id);
      final dataLen = state.page * state.pageSize;
      final newItems = all.take(dataLen).toList();
      emit(state.copyWith(products: newItems, hasMore: newItems.length < all.length, error: null));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  void upsertLocal(Product p) {
    final idx = all.indexWhere((e) => e.id == p.id);
    if (idx >= 0) {
      all[idx] = p;
    } else {
      all.insert(0, p);
    }
    all = sortByNewest(all);
    final dataLen = (state.page == 0 ? 1 : state.page) * state.pageSize;
    final newItems = all.take(dataLen).toList();
    emit(
      state.copyWith(
        products: newItems,
        hasMore: newItems.length < all.length,
        page: (state.page == 0) ? 1 : state.page,
      ),
    );
  }
}
