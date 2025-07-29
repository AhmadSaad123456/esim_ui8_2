// membership_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';

class MembershipCard extends StatelessWidget {
  const MembershipCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cardBorder, width: 1),
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: AppColors.membershipCard,
      ),
      margin: EdgeInsets.symmetric(
        horizontal: AppSizes.marginHorizontal.w,
        vertical: AppSizes.marginVertical.h,
      ),
      padding: EdgeInsets.symmetric(vertical: AppSizes.mediumPadding.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.mediumPadding.w),
            child: Text(
              AppStrings.membershipStatus,
              style: TextStyle(
                fontFamily: 'Afacad',
                color: Colors.black,
                fontSize: AppSizes.fontSizeLarge.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: AppSizes.mediumSpacing.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.mediumPadding.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.nextLevel,
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: AppColors.textGray,
                    fontSize: AppSizes.fontSizeSmall.sp,
                  ),
                ),
                Text(
                  AppStrings.silverTraveler,
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: AppColors.textGray,
                    fontSize: AppSizes.fontSizeSmall.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSizes.largeSpacing.h),
          Center(
            child: Column(
              children: [
                Text(
                  "\$20.00 USD",
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: Colors.black,
                    fontSize: AppSizes.fontSizeLarge.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: AppSizes.smallPadding.h),
                Text(
                  AppStrings.remainingPurchase,
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: AppColors.textGray,
                    fontSize: AppSizes.fontSizeSmall.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}