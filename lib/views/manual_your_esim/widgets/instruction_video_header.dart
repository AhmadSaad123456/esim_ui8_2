// instruction_video_header.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../../constants/app_strings.dart';

class InstructionVideoHeader extends StatelessWidget {
  const InstructionVideoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      AppStrings.instructionVideo,
      style: TextStyle(
        fontFamily: AppFonts.afacad,
        color: AppColors.textDark,
        fontSize: AppDimens.fontSizeL.sp,
        fontWeight: FontWeight.w600,
        height: 1.1,
      ),
      maxLines: 1,
      presetFontSizes: [18, 17, 16].map((e) => e.sp).toList(),
    );
  }
}