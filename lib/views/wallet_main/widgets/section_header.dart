import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final bool showArrow;

  const SectionHeader({
    super.key,
    required this.title,
    this.showArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AutoSizeText(
              title,
              maxLines: 1,
              style: TextStyle(
                fontSize: AppDimens.fontSizeMediumSmall.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.36,
              ),
            ),
            AutoSizeText(
              AppStrings.seeHistory,
              maxLines: 1,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.secondaryText,
                letterSpacing: 0.28,
              ),
            ),
          ],
        ),
        if (showArrow)
          SvgPicture.asset(
            'assets/images/arrow_right.svg',
            width: 24.w,
            height: 24.h,
            colorFilter: const ColorFilter.mode(
              AppColors.secondaryText,
              BlendMode.srcIn,
            ),
          ),
      ],
    );
  }
}