// promotion_banner_2.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';

class PromotionBanner2 extends StatelessWidget {
  const PromotionBanner2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.bannerVerticalPadding.h,
        horizontal: AppSizes.bannerHorizontalPadding.w,
      ),
      margin: EdgeInsets.only(bottom: AppSizes.marginVertical.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              AppStrings.promotionBanner,
              style: TextStyle(
                fontFamily: 'Afacad',
                color: AppColors.textGray,
                fontSize: 10.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}