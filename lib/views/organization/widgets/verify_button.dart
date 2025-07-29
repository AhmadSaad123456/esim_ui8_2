// widgets/verify_button.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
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
          padding: EdgeInsets.symmetric(vertical: AppSizes.spacing16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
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