// esim_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';

class ESimCard extends StatelessWidget {
  const ESimCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cardBorder, width: 1),
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: AppColors.esimCard,
      ),
      margin: EdgeInsets.symmetric(
        horizontal: AppSizes.marginHorizontal.w,
        vertical: AppSizes.marginVertical.h,
      ),
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.cardPaddingV.h,
        horizontal: AppSizes.cardPaddingH.w,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    AppAssets.item1,
                    width: AppSizes.bannerIconSize.w,
                    height: AppSizes.bannerIconSize.h,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(width: AppSizes.smallPadding.w),
                  Text(
                    AppStrings.providerName,
                    style: TextStyle(
                      fontFamily: 'Afacad',
                      color: AppColors.textGray,
                      fontSize: AppSizes.fontSizeSmall.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                AppStrings.countryName,
                style: TextStyle(
                  fontFamily: 'Afacad',
                  color: AppColors.textGray,
                  fontSize: AppSizes.fontSizeLarge.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSizes.innerCardSpacing.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.dataPlan,
                    style: TextStyle(
                      fontFamily: 'Afacad',
                      color: AppColors.textGray,
                      fontSize: AppSizes.fontSizeMedium.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    AppStrings.validity,
                    style: TextStyle(
                      fontFamily: 'Afacad',
                      color: AppColors.textGray,
                      fontSize: AppSizes.fontSizeSmall.sp,
                    ),
                  ),
                ],
              ),
              Text(
                "\$53.3",
                style: TextStyle(
                  fontFamily: 'Afacad',
                  color: AppColors.textGray,
                  fontSize: AppSizes.fontSizeXLarge.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}