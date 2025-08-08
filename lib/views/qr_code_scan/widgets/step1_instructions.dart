import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/dimens.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';

class Step1Instructions extends StatelessWidget {
  const Step1Instructions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          AppStrings.step1Title,
          style: AppTextStyles.boldLargeDark.copyWith(
            fontSize: AppDimens.fontSizeLarge.sp,
            fontWeight: FontWeight.w600,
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
          AppStrings.step1Description,
          style: AppTextStyles.bodyTextStyle.copyWith(height: 1),
          maxLines: 1,
          presetFontSizes: [
            AppDimens.fontSizeSmall.sp,
            AppDimens.fontSizeSmall.sp - 1,
            AppDimens.fontSizeSmall.sp - 2
          ],
        ),
      ],
    );
  }
}