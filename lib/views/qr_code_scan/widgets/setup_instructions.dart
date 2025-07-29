import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';
class SetupInstructions extends StatelessWidget {
  const SetupInstructions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          AppStrings.setupInstructionsTitle,
          style: AppTextStyles.bodyTextStyle.copyWith(
            fontWeight: FontWeight.bold,
            height: 1,
          ),
          maxLines: 1,
          presetFontSizes: [
            AppSizes.fontSizeSmall.sp,
            AppSizes.fontSizeSmall.sp - 1,
            AppSizes.fontSizeSmall.sp - 2
          ],
        ),
        SizedBox(height: AppSizes.spacing8.h),
        AutoSizeText(
          AppStrings.setupInstructionsSteps,
          style: AppTextStyles.bodyTextStyle.copyWith(height: 1.5),
          maxLines: 5,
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