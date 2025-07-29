// widgets/shared_bottom_button.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart'; // Add this if needed

class SharedBottomButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SharedBottomButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppSizes.bottomButtonHeight.h,
      padding: EdgeInsets.symmetric(
        horizontal: 25.w,
        vertical: AppSizes.buttonVerticalPadding.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(22.r),
        ),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: onPressed,
        child: Center(
          child: AutoSizeText(
            AppStrings.installESimButton,
            style: TextStyle(
              fontFamily: 'Afacad',
              fontWeight: FontWeight.w500,
              color: Colors.white,
              fontSize: 16.sp,
              letterSpacing: 0.3.sp,
              height: 1.1,
            ),
            maxLines: 1,
            presetFontSizes: [16, 15, 14].map((e) => e.sp).toList(),
          ),
        ),
      ),
    );
  }
}