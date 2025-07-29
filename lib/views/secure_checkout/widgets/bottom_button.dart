import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_assets.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/app_strings.dart';

import '../../../constants/dimens.dart';

class BottomButton extends StatelessWidget {
  final bool isEnabled;
  final VoidCallback? onPressed;

  const BottomButton({
    super.key,
    required this.isEnabled,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimens.padding21.w,
        vertical: AppDimens.padding20.h,
      ),
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          padding: EdgeInsets.symmetric(vertical: AppDimens.padding16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.radius12.r),
          ),
          minimumSize: Size(double.infinity, AppDimens.buttonHeight50.h),
        ),
        child: AutoSizeText(
          AppStrings.completeOrder,
          style: TextStyle(
            color: AppColors.white,
            fontSize: AppDimens.font18.sp,
            fontWeight: FontWeight.bold,
            fontFamily: AppAssets.afacadFont,
          ),
        ),
      ),
    );
  }
}