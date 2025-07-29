// widgets/network_info_row.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';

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
            fontFamily: 'Afacad',
            fontWeight: FontWeight.w400,
            color: AppColors.textGray,
            fontSize: AppSizes.fontSizeSmall.sp,
            height: 1.5,
          ),
          maxLines: 1,
          presetFontSizes: [AppSizes.fontSizeSmall.sp, AppSizes.fontSizeSmall.sp - 1, AppSizes.fontSizeSmall.sp - 2],
        ),
        SizedBox(height: AppSizes.spacingExtraSmall.h),
        AutoSizeText(
          value,
          style: TextStyle(
            fontFamily: 'Afacad',
            fontWeight: FontWeight.w700,
            color: AppColors.textGray,
            fontSize: AppSizes.fontSizeMedium.sp,
            height: 1.1,
          ),
          maxLines: 1,
          presetFontSizes: [AppSizes.fontSizeMedium.sp, AppSizes.fontSizeMedium.sp - 1, AppSizes.fontSizeMedium.sp - 2],
        ),
      ],
    );
  }
}