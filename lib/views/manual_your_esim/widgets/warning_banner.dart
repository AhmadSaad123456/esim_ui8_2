import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_assets.dart';

class WarningBanner extends StatelessWidget {
  const WarningBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppSizes.warningBannerHeight.h,
      color: AppColors.warningBannerBackground,
      padding: EdgeInsets.symmetric(horizontal: AppSizes.spacing24.w),
      child: Row(
        children: [
          SvgPicture.asset(
            AppAssets.warning,
            width: AppSizes.iconSizeMedium.w,
            height: AppSizes.spacing18.h,
          ),
          SizedBox(width: AppSizes.spacing13.w),
          Expanded(
            child: AutoSizeText(
              AppStrings.eSimWarningMessage,
              style: TextStyle(
                fontFamily: AppFonts.afacad,
                color: AppColors.warningTextColor,
                fontSize: AppSizes.fontSizeSmall.sp,
                height: 1,
              ),
              maxLines: 2,
              presetFontSizes: [14, 13, 12].map((e) => e.sp).toList(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}