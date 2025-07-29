import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';


class QrCodeContainer extends StatelessWidget {
  const QrCodeContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Remove fixed width, use full width with horizontal margin
      margin: EdgeInsets.symmetric(vertical: AppSizes.spacing15.h, horizontal: AppSizes.paddingPageHorizontal.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            AppStrings.qrCodeScanTitle,
            style: AppTextStyles.boldLargeDark.copyWith(
              fontSize: AppSizes.fontSizeLarge.sp,
              letterSpacing: 0.4.sp,
            ),
            maxLines: 1,
            presetFontSizes: [
              AppSizes.fontSizeLarge.sp,
              AppSizes.fontSizeLarge.sp - 1,
              AppSizes.fontSizeLarge.sp - 2
            ],
          ),
          SizedBox(height: AppSizes.spacing8.h),
          Container(
            // Use full width
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.esimCardBackground,
              borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius22.r),
            ),
            padding: EdgeInsets.only(top: AppSizes.spacing34.h, bottom: AppSizes.spacing20.h),
            child: Column(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppSizes.spacing9.r),
                    child: Container(
                      width: 156.w,
                      height: 156.h,
                      decoration: const BoxDecoration(
                        color: AppColors.extraCircle,
                        image: DecorationImage(
                          image: AssetImage(AppAssets.code),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppSizes.spacing12.h),
                Center(
                  child: SizedBox(
                    width: AppSizes.spacing283.w,
                    child: AutoSizeText(
                      AppStrings.qrCodeScanDescription,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyTextStyle.copyWith(
                        letterSpacing: 0.3.sp,
                        height: 2,
                      ),
                      maxLines: 2,
                      presetFontSizes: [
                        AppSizes.fontSizeSmall.sp,
                        AppSizes.fontSizeSmall.sp - 1,
                        AppSizes.fontSizeSmall.sp - 2
                      ],
                    ),
                  ),
                ),
                SizedBox(height: AppSizes.spacing20.h),
                Center(
                  child: SizedBox(
                    width: AppSizes.spacing122.w,
                    height: AppSizes.spacing40.h,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.esimCardBackground,
                        side: const BorderSide(color: AppColors.primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSizes.spacing333.r),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () {},
                      child: AutoSizeText(
                        AppStrings.activateYourESim,
                        style: AppTextStyles.bodyTextStyle.copyWith(
                          color: AppColors.primaryColor,
                          letterSpacing: 0.3.sp,
                          height: 1.1,
                        ),
                        maxLines: 1,
                        presetFontSizes: [
                          AppSizes.activateText.sp,
                          AppSizes.activateText.sp - 1,
                          AppSizes.activateText.sp - 2
                        ],
                      ),
                    ),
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