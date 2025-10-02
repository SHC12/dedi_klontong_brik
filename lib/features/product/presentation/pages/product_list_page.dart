import 'package:dedi_klontong_brik/core/locale/app_locale.dart';
import 'package:dedi_klontong_brik/core/theme/colors.dart';
import 'package:dedi_klontong_brik/core/theme/fonts.dart';
import 'package:dedi_klontong_brik/features/product/presentation/cubit/list/product_list_cubit.dart';
import 'package:dedi_klontong_brik/features/product/presentation/pages/product_form_page.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/custom_button_widget.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/product_list_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:sizer/sizer.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final tSearch = TextEditingController();
  final scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<ProductListCubit>();
    if (cubit.state.page == 0 && !cubit.state.loading) {
      cubit.fetch();
    }

    scrollCtrl.addListener(() {
      final c = context.read<ProductListCubit>();
      if (scrollCtrl.position.pixels >= scrollCtrl.position.maxScrollExtent - 200) {
        c.loadMore();
      }
    });
  }

  @override
  void dispose() {
    scrollCtrl.dispose();
    tSearch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = FlutterLocalization.instance;
    final cubit = context.read<ProductListCubit>();
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        title: Text('Dedi Klontong', style: defaultTextStyle.copyWith(fontSize: 20.sp)),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, size: 23.sp, color: whiteColor),
            onPressed: () => cubit.fetch(forceRefresh: true, search: cubit.state.search),
          ),

          PopupMenuButton<String>(
            tooltip: AppLocale.language.getString(context),
            icon: Icon(Icons.translate, size: 23.sp, color: whiteColor),
            onSelected: (code) => loc.translate(code),
            itemBuilder: (context) => [
              PopupMenuItem(value: 'en', child: Text(AppLocale.english.getString(context))),
              PopupMenuItem(value: 'id', child: Text(AppLocale.indonesian.getString(context))),
            ],
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(86),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: tSearch,
              style: defaultGreyTextStyle,
              decoration: InputDecoration(
                hintText: AppLocale.searchHint.getString(context),
                hintStyle: defaultGreyTextStyle,

                suffixIcon: IconButton(
                  icon: const Icon(Icons.search, size: 30),
                  onPressed: () => cubit.fetch(search: tSearch.text),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: greyTextColor, width: 1),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: greyTextColor, width: 1.2),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                focusColor: greyColor,
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: greyTextColor, width: 1),
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              onSubmitted: (v) => cubit.fetch(search: v),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
        child: BlocBuilder<ProductListCubit, ProductListState>(
          builder: (context, state) {
            if (state.loading && state.products.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.error != null && state.products.isEmpty) {
              return Center(child: Text('Error: ${state.error}', style: defaultTextStyle));
            }
            if (state.products.isEmpty) {
              return Center(child: Text(AppLocale.noProducts.getString(context), style: defaultTextStyle));
            }

            final totalCount = state.products.length + (state.loadingMore ? 1 : 0);
            return Stack(
              children: [
                RefreshIndicator(
                  onRefresh: () => cubit.fetch(forceRefresh: true, search: state.search),
                  child: ListView.separated(
                    controller: scrollCtrl,
                    itemCount: totalCount,
                    padding: EdgeInsets.only(bottom: 15.h),
                    separatorBuilder: (_, __) => SizedBox(height: 2.h),
                    itemBuilder: (context, i) {
                      final p = state.products[i];

                      return ProductListCardWidget(product: p);
                    },
                  ),
                ),

                if (state.loadingMore)
                  Positioned.fill(
                    child: IgnorePointer(
                      ignoring: true,
                      child: Center(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: Card(
                            key: const ValueKey('center_loader'),
                            elevation: 2,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: const Padding(
                              padding: EdgeInsets.all(16),
                              child: SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 2)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),

      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.h),
          child: Container(
            margin: EdgeInsets.only(bottom: 2.h),
            child: CustomButtonWidget(
              title: AppLocale.addProductProduct.getString(context),
              icon: Icons.add,
              onPress: () async {
                final changed = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProductFormPage()),
                );
                if (changed == true) {
                  await cubit.fetch(search: cubit.state.search, forceRefresh: false);
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
