import 'package:dedi_klontong_brik/core/locale/app_locale.dart';
import 'package:dedi_klontong_brik/core/theme/colors.dart';
import 'package:dedi_klontong_brik/core/theme/fonts.dart';
import 'package:dedi_klontong_brik/core/utils/currency_formatter.dart';
import 'package:dedi_klontong_brik/features/product/presentation/cubit/list/product_list_cubit.dart';
import 'package:dedi_klontong_brik/features/product/domain/entities/product.dart';
import 'package:dedi_klontong_brik/features/product/presentation/pages/product_detail_page.dart';
import 'package:dedi_klontong_brik/features/product/presentation/pages/product_form_page.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/product_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:sizer/sizer.dart';

class ProductListCardWidget extends StatefulWidget {
  final Product product;
  const ProductListCardWidget({super.key, required this.product});

  @override
  State<ProductListCardWidget> createState() => _ProductListCardWidgetState();
}

class _ProductListCardWidgetState extends State<ProductListCardWidget> {
  Future<bool> confirmDelete(BuildContext context, String title) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: greyColor,
        title: Text(AppLocale.confirmDeleteTitle.getString(context), style: defaultTextStyle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocale.confirmDeleteMessage.getString(context), style: defaultGreyTextStyle),
            SizedBox(height: 1.h),
            Text('"$title"', style: defaultSubGreyTextStyle),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocale.cancel.getString(context), style: defaultTextStyle.copyWith(fontSize: 16.sp)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: redColor, foregroundColor: whiteColor),
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppLocale.delete.getString(context), style: defaultTextStyle.copyWith(fontSize: 16.sp)),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailPage(productId: widget.product.id!)));
      },
      child: Container(
        decoration: BoxDecoration(color: greyColor, borderRadius: BorderRadius.circular(10.0)),
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              flex: 2,
              child: ProductImageWidget(imageName: widget.product.imageName, size: 30.w),
            ),
            SizedBox(width: 4.w),

            Flexible(
              flex: 3,
              child: SizedBox(
                width: double.infinity,
                height: 13.h,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      flex: 1,
                      child: Text(
                        widget.product.name,
                        overflow: TextOverflow.ellipsis,
                        style: defaultGreyTextStyle.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(widget.product.sku, style: defaultGreyTextStyle.copyWith(fontSize: 16.sp)),
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          flex: 1,
                          child: Text(
                            CurrencyFormatter.fromNumber(widget.product.price),
                            overflow: TextOverflow.ellipsis,
                            style: defaultGreyTextStyle.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => ProductFormPage(product: widget.product)),
                              ),
                              icon: Icon(Icons.edit_document, color: greyTextColor),
                            ),
                            IconButton(
                              onPressed: () async {
                                final ok = await confirmDelete(context, widget.product.name);
                                if (!ok) return;

                                await context.read<ProductListCubit>().softDelete(widget.product.id!);

                                if (!mounted) return;
                                ScaffoldMessenger.of(
                                  context,
                                ).showSnackBar(SnackBar(content: Text(AppLocale.deleted.getString(context))));
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
