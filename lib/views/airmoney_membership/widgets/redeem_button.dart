// redeem_button.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart' show AppStrings;

class RedeemButton extends StatelessWidget {
  final VoidCallback onPressed;

  const RedeemButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.marginHorizontal.w,
        vertical: AppSizes.marginVertical.h,
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          minimumSize: Size(double.infinity, AppSizes.buttonHeight.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
          ),
        ),
        child: Text(
          AppStrings.redeemVoucher,
          style: TextStyle(
            fontFamily: 'Afacad',
            color: Colors.white,
            fontSize: AppSizes.fontSizeLarge.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}