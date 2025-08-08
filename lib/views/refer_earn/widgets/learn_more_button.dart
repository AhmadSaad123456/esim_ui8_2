import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class LearnMoreButton extends StatelessWidget {
  final VoidCallback onPressed;

  const LearnMoreButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: AppDimens.buttonVerticalPadding),
        minimumSize: const Size.fromHeight(0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.buttonBorderRadius),
          side: const BorderSide(color: AppColors.borderColor, width: 1),
        ),
        backgroundColor: AppColors.white,
      ),
      child: Text(
        AppStrings.learnMore,
        style: TextStyle(
          fontFamily: 'Afacad',
          color: AppColors.subTextColor,
          fontSize: AppDimens.textSizeLarge.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}