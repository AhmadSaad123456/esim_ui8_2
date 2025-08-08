import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/dimens.dart';
import '../../../utils/image_utils.dart';

class AirtelCardWidget extends StatelessWidget {
  final VoidCallback onMoreDetailsPressed;

  const AirtelCardWidget({
    super.key,
    required this.onMoreDetailsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.radiusL.r),
        side: BorderSide(color: AppColors.cardBorder, width: 1.w),
      ),
      color: AppColors.esimCard,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: AppDimens.spaceM.h,
          horizontal: AppDimens.spaceL.w,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    ImageUtils.safeImage(
                      AppAssets.item1,
                      AppDimens.iconSizeM.w,
                      AppDimens.iconSizeM.h,
                      fallbackIcon: Icons.signal_cellular_alt,
                    ),
                    SizedBox(width: AppDimens.spaceS.w),
                    AutoSizeText(
                      AppStrings.providerName,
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
                AutoSizeText(
                  AppStrings.thirteenCountries,
                  minFontSize: 12,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    color: AppColors.textGray,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppDimens.spacingMediumSmall.h),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AutoSizeText(
                        AppStrings.iccidNumber,
                        minFontSize: 12,
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: AppFonts.primary,
                          color: AppColors.textGray,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AutoSizeText(
                        AppStrings.exampleIccid,
                        minFontSize: 8,
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: AppFonts.primary,
                          color: AppColors.textGray,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      AppStrings.available,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppColors.textGray,
                        fontSize: 12.sp,
                      ),
                    ),
                    AutoSizeText(
                      AppStrings.examplePrice,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppColors.textGray,
                        fontSize: 48.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: AppDimens.spaceM.h),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: onMoreDetailsPressed,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColors.textGray, width: 1.w),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: AppDimens.spacingMediumSmall.h),
                ),
                child: AutoSizeText(
                  AppStrings.moreDetails,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textGray,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}