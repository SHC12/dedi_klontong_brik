import 'package:dedi_klontong_brik/core/theme/colors.dart';
import 'package:dedi_klontong_brik/core/theme/fonts.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CustomDropdownWidget<T> extends StatelessWidget {
  const CustomDropdownWidget({
    super.key,
    required this.label,
    required this.items,
    required this.onChanged,
    this.value,
    this.validator,
    this.enabled = true,
  });

  final String label;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;
  final T? value;
  final FormFieldValidator<T>? validator;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: defaultGreyTextStyle),
        SizedBox(height: 1.h),
        DropdownButtonFormField<T>(
          value: value,
          validator: validator,
          onChanged: enabled ? onChanged : null,
          dropdownColor: greyColor,
          iconSize: 0,
          isDense: false,
          style: defaultSubGreyTextStyle,
          items: items,
          decoration: InputDecoration(
            filled: true,
            fillColor: greyColor,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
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
            suffixIcon: Padding(
              padding: EdgeInsets.only(right: 4.w),
              child: Icon(Icons.keyboard_arrow_down_rounded, color: greyTextColor, size: 20.sp),
            ),
          ),
        ),
      ],
    );
  }
}
