import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/dimens.dart';
import '../../../utils/image_utils.dart';
import 'data_remaining_widget.dart';

class DataUsageCardWidget extends StatelessWidget {
  const DataUsageCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
      ),
      color: AppColors.countryCardBackground,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppDimens.spaceL.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDimens.spaceS.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ImageUtils.safeImage(
                        AppAssets.item2,
                        AppDimens.iconSizeM.w,
                        AppDimens.iconSizeM.h,
                        fallbackIcon: Icons.signal_cellular_alt,
                      ),
                      SizedBox(width: AppDimens.spaceS.w),
                      AutoSizeText(
                        AppStrings.dataUsage,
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
            ),
            SizedBox(height: AppDimens.spaceM.h),
            Padding(
              padding: EdgeInsets.only(
                right: AppDimens.spaceXL.w,
                left: AppDimens.spaceS.w,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AutoSizeText.rich(
                    maxLines: 2,
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${AppStrings.dataPlan}\n',
                          style: TextStyle(
                            fontFamily: AppFonts.primary,
                            color: AppColors.textGray,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: AppStrings.validity,
                          style: TextStyle(
                            fontFamily: AppFonts.primary,
                            color: AppColors.textGray,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AutoSizeText(
                        AppStrings.examplePrice,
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
                ],
              ),
            ),
            SizedBox(height: AppDimens.spacing35.h),
            Align(
              alignment: Alignment.bottomCenter,
              child: DataRemainingWidget(
                totalData: 3.0,
                remainingData: 1.43,
                width: 177.12.w,
                height: 157.59.h,
              ),
            ),
          ],
        ),
      ),
    );
  }
}