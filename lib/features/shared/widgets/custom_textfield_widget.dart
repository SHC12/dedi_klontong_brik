import 'package:dedi_klontong_brik/core/theme/colors.dart';
import 'package:dedi_klontong_brik/core/theme/fonts.dart';
import 'package:dedi_klontong_brik/core/utils/currency_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

class CustomTextfieldWidget extends StatelessWidget {
  final String? title;
  final TextEditingController? tController;
  final TextInputType? keyboardType;
  final bool? isMultineLine;
  final bool isCurrency;
  const CustomTextfieldWidget({
    super.key,
    this.title,
    this.tController,
    this.keyboardType,
    this.isMultineLine,
    this.isCurrency = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title ?? '', style: defaultGreyTextStyle),
        SizedBox(height: 1.h),
        TextFormField(
          controller: tController,
          keyboardType: keyboardType ?? TextInputType.text,
          minLines: isMultineLine == true ? 3 : 1,
          maxLines: isMultineLine == true ? 10 : 1,
          enabled: true,
          style: defaultSubGreyTextStyle,
          inputFormatters: isCurrency ? [FilteringTextInputFormatter.digitsOnly, const CurrencyInputFormatter()] : null,
          decoration: InputDecoration(
            filled: true,
            fillColor: greyColor,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: greyColor, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: greyTextColor, width: 1.2),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: greyColor, width: 1),
            ),
          ),
        ),
      ],
    );
  }
}
