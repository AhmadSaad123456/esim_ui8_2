// package_item_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_fonts.dart';
import '../../../utils/image_utils.dart';

class PackageItemWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String data;
  final String validity;
  final String country;
  final String price;
  final Color color;

  const PackageItemWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.data,
    required this.validity,
    required this.country,
    required this.price,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        side: BorderSide(color: AppColors.cardBorder, width: 1.w),
      ),
      color: color,
      child: Padding(
        padding: EdgeInsets.all(AppSizes.paddingMedium.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ImageUtils.safeImage(
                      icon,
                      AppSizes.headerIconSize.w,
                      AppSizes.headerIconSize.h,
                      fallbackIcon: Icons.signal_cellular_alt,
                    ),
                    SizedBox(width: AppSizes.smallPadding.w),
                    AutoSizeText(
                      title,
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
                SizedBox(height: AppSizes.innerCardSpacing.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      data,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppColors.textGray,
                        fontSize: 14.sp, // Responsive font
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    AutoSizeText(
                      validity,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppColors.textGray,
                        fontSize: 12.sp, // Responsive font
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AutoSizeText(
                  country,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    color: AppColors.textGray,
                    fontSize: 16.sp, // Responsive font
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: AppSizes.spacing38.h),
                AutoSizeText(
                  price,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    color: AppColors.textGray,
                    fontSize: 24.sp, // Responsive font
                    fontWeight: FontWeight.bold,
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