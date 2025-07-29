import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';

class InstallationGuide extends StatelessWidget {
  const InstallationGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          AppStrings.installationGuide,
          style: AppTextStyles.boldLargeDark.copyWith(
            fontSize: AppSizes.fontSizeLarge.sp,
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
          AppStrings.installationGuideSteps,
          style: AppTextStyles.bodyTextStyle.copyWith(
            fontSize: AppSizes.fontSizeExtraSmall.sp,
            height: 2,
          ),
          maxLines: 6,
          presetFontSizes: [
            AppSizes.fontSizeExtraSmall.sp,
            AppSizes.fontSizeExtraSmall.sp - 1,
            AppSizes.fontSizeExtraSmall.sp - 2
          ],
        ),
      ],
    );
  }
}