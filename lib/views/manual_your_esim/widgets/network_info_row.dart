// network_info_row.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/dimens.dart'; // Updated import

class NetworkInfoRow extends StatelessWidget {
  final String title;
  final String value;

  const NetworkInfoRow({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          title,
          style: TextStyle(
            fontFamily: AppFonts.afacad,
            color: AppColors.textSecondary,
            fontSize: AppDimens.fontSizeS.sp,
            height: 1.5,
          ),
          maxLines: 1,
          presetFontSizes: [14, 13, 12].map((e) => e.sp).toList(),
        ),
        SizedBox(height: AppDimens.spaceXS.h),
        AutoSizeText(
          value,
          style: TextStyle(
            fontFamily: AppFonts.afacad,
            color: AppColors.textSecondary,
            fontSize: AppDimens.fontSizeM.sp,
            fontWeight: FontWeight.w500,
            height: 1.1,
          ),
          maxLines: 1,
          presetFontSizes: [16, 15, 14].map((e) => e.sp).toList(),
        ),
      ],
    );
  }
}