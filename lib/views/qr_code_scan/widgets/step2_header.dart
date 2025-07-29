import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';
class Step2Header extends StatelessWidget {
  const Step2Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          AppStrings.step2Title,
          style: AppTextStyles.boldLargeDark.copyWith(
            fontSize: AppSizes.fontSizeLarge.sp,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          presetFontSizes: [
            AppSizes.fontSizeLarge.sp,
            AppSizes.fontSizeLarge.sp - 1,
            AppSizes.fontSizeLarge.sp - 2
          ],
        ),
        SizedBox(height: AppSizes.spacing8.h),
        AutoSizeText(
          AppStrings.step2Description,
          style: AppTextStyles.bodyTextStyle.copyWith(height: 2),
          maxLines: 2,
          presetFontSizes: [
            AppSizes.fontSizeSmall.sp,
            AppSizes.fontSizeSmall.sp - 1,
            AppSizes.fontSizeSmall.sp - 2
          ],
        ),
      ],
    );
  }
}