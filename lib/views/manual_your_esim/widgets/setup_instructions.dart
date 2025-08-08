// setup_instructions.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../../constants/app_strings.dart';

class SetupInstructions extends StatelessWidget {
  const SetupInstructions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          AppStrings.setupInstructionsTitle,
          style: TextStyle(
            fontFamily: AppFonts.afacad,
            color: AppColors.textSecondary,
            fontSize: AppDimens.fontSizeS.sp,
            fontWeight: FontWeight.bold,
            height: 1,
          ),
          maxLines: 1,
          presetFontSizes: [14, 13, 12].map((e) => e.sp).toList(),
        ),
        SizedBox(height: AppDimens.spacing22.h),
        AutoSizeText(
          AppStrings.setupInstructionsSteps,
          style: TextStyle(
            fontFamily: AppFonts.afacad,
            color: AppColors.textSecondary,
            fontSize: AppDimens.fontSizeS.sp,
            height: 1.5,
          ),
          maxLines: 5,
          presetFontSizes: [14, 13, 12].map((e) => e.sp).toList(),
        ),
      ],
    );
  }
}