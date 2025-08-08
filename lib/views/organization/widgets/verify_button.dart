import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart';

class VerifyButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final TextStyle style;

  const VerifyButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.textGray,
          padding: EdgeInsets.symmetric(vertical: AppDimens.spacing16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
            side: const BorderSide(
              color: AppColors.textGray,
              width: 1,
            ),
          ),
        ),
        child: Text(text, style: style),
      ),
    );
  }
}