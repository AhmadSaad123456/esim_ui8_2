// my_package_card_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_fonts.dart';
import '../../../utils/image_utils.dart';

class MyPackageCardWidget extends StatelessWidget {
  final VoidCallback onActivePressed;

  const MyPackageCardWidget({
    super.key,
    required this.onActivePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
      ),
      color: AppColors.countryCardBackground,
      child: Padding(
        padding: EdgeInsets.all(AppSizes.mediumPadding.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ImageUtils.safeImage(
                  AppAssets.item2,
                  AppSizes.headerIconSize.w,
                  AppSizes.headerIconSize.h,
                  fallbackIcon: Icons.signal_cellular_alt,
                ),
                SizedBox(width: AppSizes.smallPadding.w),
                AutoSizeText(
                  AppStrings.myPackage,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    color: AppColors.textGray,
                    fontSize: 14.sp, // Responsive font
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.spacing21.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      AppStrings.dataPlan,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppColors.textGray,
                        fontSize: 14.sp, // Responsive font
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    AutoSizeText(
                      AppStrings.sevenDays,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppColors.textGray,
                        fontSize: 12.sp, // Responsive font
                      ),
                    ),
                  ],
                ),
                OutlinedButton(
                  onPressed: onActivePressed,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.primaryColor, width: 1.w),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.spacingMediumSmall.w,
                      vertical: AppSizes.smallPadding.h,
                    ),
                  ),
                  child: AutoSizeText(
                    AppStrings.active,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: AppFonts.primary,
                      color: AppColors.primaryColor,
                      fontSize: 14.sp, // Responsive font
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}