import 'package:dedi_klontong_brik/core/theme/colors.dart';
import 'package:dedi_klontong_brik/core/theme/fonts.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class SectionImageWidget extends StatelessWidget {
  final String? title;
  final VoidCallback? pickAndSaveImage;
  final DecorationImage? previewImage;
  final Widget? child;
  const SectionImageWidget({super.key, this.title, this.pickAndSaveImage, this.previewImage, this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: pickAndSaveImage,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title ?? '', style: defaultGreyTextStyle),
          SizedBox(height: 1.h),
          Container(
            width: double.infinity,
            height: 30.h,
            decoration: BoxDecoration(
              color: greyColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: greyColor),
              image: previewImage,
            ),
            child: child,
          ),
        ],
      ),
    );
  }
}
