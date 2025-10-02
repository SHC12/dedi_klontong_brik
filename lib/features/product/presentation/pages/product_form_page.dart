import 'dart:io';

import 'package:dedi_klontong_brik/core/locale/app_locale.dart';
import 'package:dedi_klontong_brik/core/theme/colors.dart';
import 'package:dedi_klontong_brik/core/theme/fonts.dart';
import 'package:dedi_klontong_brik/core/utils/currency_formatter.dart';
import 'package:dedi_klontong_brik/features/product/presentation/cubit/list/product_list_cubit.dart';
import 'package:dedi_klontong_brik/features/product/presentation/cubit/mutate/product_mutation_cubit.dart';
import 'package:dedi_klontong_brik/features/product/domain/entities/product_categories.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/custom_button_widget.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/custom_dropdown_widget.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/custom_textfield_widget.dart';
import 'package:dedi_klontong_brik/features/shared/widgets/section_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sizer/sizer.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/product.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product;
  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final tName = TextEditingController();
  final tSku = TextEditingController();
  final tPrice = TextEditingController();
  final tStock = TextEditingController();
  final tDesc = TextEditingController();

  String _categoryId = ProductCategories.other.id;
  String? imageName;
  File? previewFile;

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    if (product != null) {
      tName.text = product.name;
      tSku.text = product.sku;
      tDesc.text = product.description ?? '';
      tPrice.text = product.price.toString();
      tStock.text = product.stock.toString();
      _categoryId = product.categoryId;
      imageName = product.imageName;

      loadPreviewImage(imageName);
    }
  }

  Future<void> loadPreviewImage(String? imageName) async {
    if (imageName == null) return;
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, imageName));
    if (await file.exists()) {
      setState(() => previewFile = file);
    }
  }

  Future<String?> pickAndSaveImage() async {
    final picker = ImagePicker();
    final x = await picker.pickImage(source: ImageSource.gallery, maxWidth: 1600, imageQuality: 85);
    if (x == null) return null;
    final dir = await getApplicationDocumentsDirectory();
    final ext = p.extension(x.path).toLowerCase();
    final id = const Uuid().v4().substring(0, 8);
    final fileName = 'prod_${DateTime.now().millisecondsSinceEpoch}_$id$ext';
    final dest = File(p.join(dir.path, fileName));
    await File(x.path).copy(dest.path);

    setState(() {
      imageName = fileName;
      previewFile = dest;
    });
    return fileName;
  }

  @override
  void dispose() {
    tName.dispose();
    tSku.dispose();
    tPrice.dispose();
    tStock.dispose();
    tDesc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.product != null;
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, size: 23.sp, color: whiteColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isEdit ? AppLocale.productEdit.getString(context) : AppLocale.addProductProduct.getString(context),
          style: defaultTextStyle,
        ),
      ),
      body: BlocConsumer<ProductMutationCubit, ProductMutationState>(
        listener: (context, state) {
          if (!state.loading && state.error == null && state.data != null) {
            context.read<ProductListCubit>().upsertLocal(state.data!);
            Navigator.pop(context, true);
          }
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
          }
        },
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              CustomTextfieldWidget(title: AppLocale.productName.getString(context), tController: tName),
              SizedBox(height: 1.h),
              CustomTextfieldWidget(title: AppLocale.sku.getString(context), tController: tSku),
              SizedBox(height: 1.h),
              CustomTextfieldWidget(
                title: AppLocale.description.getString(context),

                tController: tDesc,
                isMultineLine: true,
              ),
              SizedBox(height: 1.h),
              CustomDropdownWidget<String>(
                label: AppLocale.category.getString(context),

                value: _categoryId,
                items: ProductCategories.all.map((c) => DropdownMenuItem(value: c.id, child: Text(c.name))).toList(),
                onChanged: (v) {
                  if (state.loading) return; // guard
                  setState(() => _categoryId = v ?? _categoryId);
                },
                // onChanged: (v) => state.loading ? null : (v) => setState(() => _categoryId = v ?? _categoryId),
              ),
              SizedBox(height: 1.h),
              CustomTextfieldWidget(
                title: AppLocale.price.getString(context),

                tController: tPrice,
                keyboardType: TextInputType.number,
                isCurrency: true,
              ),
              SizedBox(height: 1.h),
              CustomTextfieldWidget(title: AppLocale.stock.getString(context), tController: tStock),
              SizedBox(height: 1.h),

              SectionImageWidget(
                title: AppLocale.image.getString(context),
                previewImage: previewFile != null
                    ? DecorationImage(image: FileImage(previewFile!), fit: BoxFit.fitHeight)
                    : null,
                pickAndSaveImage: state.loading ? null : pickAndSaveImage,
                child: previewFile == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.image_outlined, color: greyTextColor, size: 25.sp),
                          SizedBox(height: 1.h),
                          Text(AppLocale.pickImage.getString(context), style: defaultSubGreyTextStyle),
                        ],
                      )
                    : null,
              ),

              SizedBox(height: 4.h),

              CustomButtonWidget(
                title: state.loading
                    ? AppLocale.saving.getString(context)
                    : (isEdit ? AppLocale.saveChanges : AppLocale.save.getString(context)),
                icon: Icons.add,
                onPress: state.loading
                    ? null
                    : () {
                        final now = DateTime.now();
                        final selected = ProductCategories.byId(_categoryId);

                        print('selected: ${selected.id}');
                        final p = Product(
                          id: widget.product?.id,
                          name: tName.text.trim(),
                          sku: tSku.text.trim(),
                          price: double.tryParse(CurrencyFormatter.toRaw(tPrice.text.trim())) ?? 0,
                          stock: int.tryParse(tStock.text.trim()) ?? 0,
                          description: tDesc.text.trim().isEmpty ? null : tDesc.text.trim(),
                          categoryId: selected.id,
                          categoryName: selected.name,
                          imageName: imageName,
                          createdAt: now,
                          createdBy: 'user',
                          updatedAt: isEdit ? now : null,
                          updatedBy: 'user',
                        );
                        if (isEdit) {
                          context.read<ProductMutationCubit>().update(p);
                        } else {
                          context.read<ProductMutationCubit>().create(p);
                        }
                      },
              ),

              SizedBox(height: 4.h),
            ],
          );
        },
      ),
    );
  }
}
