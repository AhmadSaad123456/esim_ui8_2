import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/dimens.dart';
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
            fontSize: AppDimens.fontSizeLarge.sp,
          ),
          maxLines: 1,
          presetFontSizes: [
            AppDimens.fontSizeLarge.sp,
            AppDimens.fontSizeLarge.sp - 1,
            AppDimens.fontSizeLarge.sp - 2
          ],
        ),
        SizedBox(height: AppDimens.spacing8.h),
        AutoSizeText(
          AppStrings.installationGuideSteps,
          style: AppTextStyles.bodyTextStyle.copyWith(
            fontSize: AppDimens.fontSizeExtraSmall.sp,
            height: 2,
          ),
          maxLines: 6,
          presetFontSizes: [
            AppDimens.fontSizeExtraSmall.sp,
            AppDimens.fontSizeExtraSmall.sp - 1,
            AppDimens.fontSizeExtraSmall.sp - 2
          ],
        ),
      ],
    );
  }
}