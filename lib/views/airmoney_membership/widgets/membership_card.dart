import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class MembershipCard extends StatelessWidget {
  const MembershipCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.membershipCard,
        borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      margin: EdgeInsets.symmetric(
        horizontal: AppDimens.marginHorizontal.w,
        vertical: AppDimens.marginVertical.h,
      ),
      padding: EdgeInsets.symmetric(vertical: AppDimens.spaceM.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.spaceM.w),
            child: Text(
              AppStrings.membershipStatus,
              style: TextStyle(
                fontFamily: 'Afacad',
                color: Colors.black,
                fontSize: AppDimens.fontSizeMediumSmall.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: AppDimens.spacing18.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.spaceM.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.nextLevel,
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: AppColors.textGray,
                    fontSize: AppDimens.fontSizeExtraSmall.sp,
                  ),
                ),
                Text(
                  AppStrings.silverTraveler,
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: AppColors.textGray,
                    fontSize: AppDimens.fontSizeExtraSmall.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppDimens.spaceL.h),
          Center(
            child: Column(
              children: [
                Text(
                  "\$20.00 USD",
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: Colors.black,
                    fontSize: AppDimens.fontSizeMedium.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: AppDimens.spaceS.h),
                Text(
                  AppStrings.remainingPurchase,
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: AppColors.textGray,
                    fontSize: AppDimens.fontSizeExtraSmall.sp,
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
