import 'package:dedi_klontong_brik/features/product/domain/entities/product.dart';
import 'package:dedi_klontong_brik/features/product/domain/repositories/product_repository.dart';
import 'package:dedi_klontong_brik/features/product/presentation/cubit/list/product_list_cubit.dart';
import 'package:dedi_klontong_brik/features/product/presentation/pages/product_list_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../helpers/pump_app.dart';
import '../helpers/test_bootstrap.dart';

class FakeListCubit extends ProductListCubit {
  FakeListCubit() : super(_FakeRepo());

  void emitLoaded(List<Product> items) {
    emit(
      ProductListState(
        loading: false,
        loadingMore: false,
        products: items,
        error: null,
        hasMore: false,
        page: items.isEmpty ? 0 : 1,
        pageSize: 20,
        search: '',
      ),
    );
  }
}

class _FakeRepo implements ProductRepository {
  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  setUpAll(() async {
    await initTestApp();
  });
  testWidgets('ProductListPage', (tester) async {
    final now = DateTime(2025, 10, 2, 9, 30).toUtc();
    final older = now.subtract(const Duration(minutes: 10));

    final items = [
      Product(
        id: '1',
        name: 'Old',
        sku: 'O',
        price: 1,
        stock: 1,
        categoryId: 'other',
        categoryName: 'Other',
        createdAt: older,
      ),
      Product(
        id: '2',
        name: 'New',
        sku: 'N',
        price: 1,
        stock: 1,
        categoryId: 'other',
        categoryName: 'Other',
        createdAt: now,
      ),
    ];

    final cubit = FakeListCubit()..emitLoaded(items);

    await tester.pumpWidget(
      pumpApp(
        child: BlocProvider<ProductListCubit>.value(value: cubit, child: const ProductListPage()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('New'), findsOneWidget);
    expect(find.text('Old'), findsOneWidget);
  });
}
