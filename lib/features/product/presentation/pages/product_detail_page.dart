import 'package:dedi_klontong_brik/core/locale/app_locale.dart';
import 'package:dedi_klontong_brik/core/theme/colors.dart';
import 'package:dedi_klontong_brik/core/theme/fonts.dart';
import 'package:dedi_klontong_brik/core/utils/currency_formatter.dart';
import 'package:dedi_klontong_brik/features/product/presentation/cubit/detail/product_detail_cubit.dart';
import 'package:dedi_klontong_brik/features/product/presentation/cubit/mutate/product_mutation_cubit.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/custom_button_widget.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/product_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:sizer/sizer.dart';
import 'product_form_page.dart';

class ProductDetailPage extends StatelessWidget {
  final String productId;
  const ProductDetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ProductDetailCubit(context.read<ProductMutationCubit>().repo)..load(productId, forceRefresh: false),
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: backgroundColor,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.chevron_left, size: 23.sp, color: whiteColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(AppLocale.productDetail.getString(context), style: defaultTextStyle),
        ),
        body: BlocBuilder<ProductDetailCubit, ProductDetailState>(
          builder: (context, state) {
            if (state.loading) return const Center(child: CircularProgressIndicator());
            if (state.error != null) return Center(child: Text('Error: ${state.error}'));
            final p = state.data!;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: ProductImageWidget(imageName: p.imageName, size: 30.w),
                  ),
                ),
                SizedBox(height: 2.h),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
                  decoration: BoxDecoration(color: greyColor, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(AppLocale.productName.getString(context), style: defaultSubGreyTextStyle),
                          Text(p.name, style: defaultSubGreyTextStyle),
                        ],
                      ),
                      SizedBox(height: 1.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(AppLocale.sku.getString(context), style: defaultSubGreyTextStyle),
                          Text(p.sku, style: defaultSubGreyTextStyle),
                        ],
                      ),
                      SizedBox(height: 1.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(AppLocale.category.getString(context), style: defaultSubGreyTextStyle),
                          Text(p.categoryName, style: defaultSubGreyTextStyle),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 2.h),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
                  decoration: BoxDecoration(color: greyColor, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(AppLocale.price.getString(context), style: defaultSubGreyTextStyle),
                          Text(CurrencyFormatter.fromNumber(p.price), style: defaultSubGreyTextStyle),
                        ],
                      ),
                      SizedBox(height: 1.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(AppLocale.stock.getString(context), style: defaultSubGreyTextStyle),
                          Text(p.stock.toString(), style: defaultSubGreyTextStyle),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
                  decoration: BoxDecoration(color: greyColor, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppLocale.description.getString(context), style: defaultSubGreyTextStyle),
                      Text(p.description ?? '-', style: defaultSubGreyTextStyle),
                    ],
                  ),
                ),
                SizedBox(height: 4.h),
                CustomButtonWidget(
                  title: AppLocale.productEdit.getString(context),
                  icon: Icons.edit,
                  onPress: () async {
                    final changed = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProductFormPage(product: p)),
                    );

                    if (!context.mounted) return;

                    if (changed == true) {
                      await context.read<ProductDetailCubit>().load(productId, forceRefresh: true);
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
