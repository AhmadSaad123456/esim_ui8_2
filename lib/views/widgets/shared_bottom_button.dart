import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart';
import '../../../constants/app_strings.dart';

class SharedBottomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const SharedBottomButton({
    super.key,
    required this.onPressed,
    this.text = AppStrings.installESimButton,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppDimens.bottomNavBarHeight.h,
      padding: EdgeInsets.symmetric(
        horizontal: 25.w, // Using direct value since constant missing
        vertical: 11.h, // Using direct value
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppDimens.bottomNavBarBorderRadius.r),
        ),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.radiusS.r),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: onPressed,
        child: Center(
          child: AutoSizeText(
            text,
            style: TextStyle(
              fontFamily: 'Afacad',
              fontWeight: FontWeight.w500,
              color: Colors.white,
              fontSize: 16.sp, // Using direct value
              letterSpacing: 0.3.sp,
              height: 1.1,
            ),
            maxLines: 1,
            presetFontSizes: [16, 15, 14].map((e) => e.sp).toList(), // Using direct values
          ),
        ),
      ),
    );
  }
}