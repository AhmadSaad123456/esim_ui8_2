import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/dimens.dart';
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
        borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
        side: BorderSide(color: AppColors.cardBorder, width: 1.w),
      ),
      color: color,
      child: Padding(
        padding: EdgeInsets.all(AppDimens.spaceM.w),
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
                      AppDimens.iconSizeM.w,
                      AppDimens.iconSizeM.h,
                      fallbackIcon: Icons.signal_cellular_alt,
                    ),
                    SizedBox(width: AppDimens.spaceS.w),
                    AutoSizeText(
                      title,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppColors.textGray,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppDimens.innerCardSpacing.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      data,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppColors.textGray,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    AutoSizeText(
                      validity,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppColors.textGray,
                        fontSize: 12.sp,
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
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: AppDimens.spacing38.h),
                AutoSizeText(
                  price,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    color: AppColors.textGray,
                    fontSize: 24.sp,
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