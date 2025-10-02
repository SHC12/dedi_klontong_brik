import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'package:dedi_klontong_brik/features/product/presentation/pages/product_form_page.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/custom_textfield_widget.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/custom_dropdown_widget.dart';

import 'package:dedi_klontong_brik/features/product/presentation/cubit/mutate/product_mutation_cubit.dart';
import 'package:dedi_klontong_brik/features/product/domain/repositories/product_repository.dart';
import 'package:dedi_klontong_brik/features/product/domain/entities/product.dart';

import '../helpers/pump_app.dart';
import '../helpers/test_bootstrap.dart';

class MockProductRepository extends Mock implements ProductRepository {}

void main() {
  setUpAll(() async {
    await initTestApp();
    registerFallbackValue(
      Product(id: 'x', name: 'x', sku: 'x', price: 0, stock: 0, categoryId: 'CAT-OTHER', categoryName: 'Other'),
    );
  });

  testWidgets('ProductFormPage has Name, SKU, Price, Stock, Description & Category', (tester) async {
    final repo = MockProductRepository();

    final mutationCubit = ProductMutationCubit(repo);

    await tester.pumpWidget(
      pumpApp(
        blocProviders: [BlocProvider<ProductMutationCubit>.value(value: mutationCubit)],
        child: const ProductFormPage(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(CustomTextfieldWidget), findsWidgets);
    expect(find.byType(CustomDropdownWidget<String>), findsOneWidget);
  });
}
