import 'package:dedi_klontong_brik/core/theme/colors.dart';
import 'package:dedi_klontong_brik/core/theme/fonts.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CustomButtonWidget extends StatelessWidget {
  final String? title;
  final IconData? icon;
  final Function()? onPress;
  const CustomButtonWidget({super.key, this.title, this.icon, this.onPress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 6.h,
      child: FilledButton.icon(
        icon: Icon(icon, size: 20.sp, color: greyTextColor),
        label: Text(title ?? '', style: defaultGreyTextStyle),
        style: ButtonStyle(backgroundColor: WidgetStateProperty.all(greyColor)),
        onPressed: onPress,
      ),
    );
  }
}
