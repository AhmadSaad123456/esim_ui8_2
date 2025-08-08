// step2_header.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../../constants/app_strings.dart';

class Step2Header extends StatelessWidget {
  const Step2Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          AppStrings.step2Title,
          style: TextStyle(
            fontFamily: AppFonts.afacad,
            color: AppColors.textDark,
            fontSize: AppDimens.fontSizeL.sp,
            fontWeight: FontWeight.w600,
            height: 1.1,
          ),
          maxLines: 1,
          presetFontSizes: [18, 17, 16].map((e) => e.sp).toList(),
        ),
        SizedBox(height: AppDimens.spacing22.h),
        AutoSizeText(
          AppStrings.step2Description,
          style: TextStyle(
            fontFamily: AppFonts.afacad,
            color: AppColors.textSecondary,
            fontSize: AppDimens.fontSizeS.sp,
            height: 2,
          ),
          maxLines: 2,
          presetFontSizes: [14, 13, 12].map((e) => e.sp).toList(),
        ),
      ],
    );
  }
}