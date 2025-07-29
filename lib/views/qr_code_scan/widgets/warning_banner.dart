import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';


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
            width: AppSizes.iconSizeMediumm.w,
            height: AppSizes.spacing18.h,
          ),
          SizedBox(width: AppSizes.spacing13.w),
          Expanded(
            child: AutoSizeText(
              AppStrings.eSimWarningMessage,
              style: AppTextStyles.bodyTextStyle.copyWith(
                color: AppColors.warningTextColor,
                height: 1,
              ),
              maxLines: 2,
              presetFontSizes: [
                AppSizes.fontSizeSmall.sp,
                AppSizes.fontSizeSmall.sp - 1,
                AppSizes.fontSizeSmall.sp - 2
              ],
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}