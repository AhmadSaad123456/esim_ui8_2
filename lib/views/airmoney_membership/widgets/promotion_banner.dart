// promotion_banner.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';

class PromotionBanner extends StatelessWidget {
  const PromotionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.promotionBanner,
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.bannerVerticalPadding.h,
        horizontal: AppSizes.bannerHorizontalPadding.w,
      ),
      margin: EdgeInsets.only(bottom: AppSizes.marginVertical.h),
      child: Row(
        children: [
          SvgPicture.asset(
            AppAssets.percent,
            width: AppSizes.bannerIconSize.w,
            height: AppSizes.bannerIconSize.h,
            fit: BoxFit.fill,
          ),
          SizedBox(width: AppSizes.bannerGap.w),
          Expanded(
            child: Text(
              AppStrings.promotionBanner,
              style: TextStyle(
                fontFamily: 'Afacad',
                color: AppColors.textGray,
                fontSize: AppSizes.fontSizeSmall.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}