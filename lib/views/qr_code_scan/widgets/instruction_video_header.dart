import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/dimens.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';

class InstructionVideoHeader extends StatelessWidget {
  const InstructionVideoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      AppStrings.instructionVideo,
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
    );
  }
}