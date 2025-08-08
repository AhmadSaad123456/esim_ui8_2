import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class ShareButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ShareButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonColor,
        minimumSize: Size.fromHeight(AppDimens.buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.buttonBorderRadius),
        ),
      ),
      child: Text(
        AppStrings.shareNow,
        style: TextStyle(
          fontFamily: 'Afacad',
          color: AppColors.white,
          fontSize: AppDimens.fontSizeMedium.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}