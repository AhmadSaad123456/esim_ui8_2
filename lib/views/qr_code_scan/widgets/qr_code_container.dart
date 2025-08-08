import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';

class QrCodeContainer extends StatelessWidget {
  const QrCodeContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppDimens.spacing15.h, horizontal: AppDimens.paddingPageHorizontal.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            AppStrings.qrCodeScanTitle,
            style: AppTextStyles.boldLargeDark.copyWith(
              fontSize: AppDimens.fontSizeLarge.sp,
              letterSpacing: 0.4.sp,
            ),
            maxLines: 1,
            presetFontSizes: [
              AppDimens.fontSizeLarge.sp,
              AppDimens.fontSizeLarge.sp - 1,
              AppDimens.fontSizeLarge.sp - 2
            ],
          ),
          SizedBox(height: AppDimens.spacing8.h),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.esimCardBackground,
              borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius22.r),
            ),
            padding: EdgeInsets.only(top: AppDimens.spacing34.h, bottom: AppDimens.spacing20.h),
            child: Column(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppDimens.spacing9.r),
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
                SizedBox(height: AppDimens.spacing12.h),
                Center(
                  child: SizedBox(
                    width: AppDimens.spacing283.w,
                    child: AutoSizeText(
                      AppStrings.qrCodeScanDescription,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyTextStyle.copyWith(
                        letterSpacing: 0.3.sp,
                        height: 2,
                      ),
                      maxLines: 2,
                      presetFontSizes: [
                        AppDimens.fontSizeSmall.sp,
                        AppDimens.fontSizeSmall.sp - 1,
                        AppDimens.fontSizeSmall.sp - 2
                      ],
                    ),
                  ),
                ),
                SizedBox(height: AppDimens.spacing20.h),
                Center(
                  child: SizedBox(
                    width: AppDimens.spacing122.w,
                    height: AppDimens.spacing40.h,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.esimCardBackground,
                        side: const BorderSide(color: AppColors.primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppDimens.spacing333.r),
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
                          AppDimens.activateText.sp,
                          AppDimens.activateText.sp - 1,
                          AppDimens.activateText.sp - 2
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