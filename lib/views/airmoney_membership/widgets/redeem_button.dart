import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart' show AppStrings;
import '../../../constants/dimens.dart';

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
        horizontal: AppDimens.marginHorizontal.w,
        vertical: AppDimens.marginVertical.h,
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          minimumSize: Size(double.infinity, AppDimens.buttonHeight.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
          ),
        ),
        child: Text(
          AppStrings.redeemVoucher,
          style: TextStyle(
            fontFamily: 'Afacad',
            color: Colors.white,
            fontSize: AppDimens.fontSizeL.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}