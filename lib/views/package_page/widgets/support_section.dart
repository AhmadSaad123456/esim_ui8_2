import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:esim_ui8/constants/app_assets.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/app_sizes.dart';
import 'package:esim_ui8/constants/app_text_styles.dart';
import 'package:esim_ui8/utils/svg_utils.dart'; // Added import

class SupportSection extends StatelessWidget {
  const SupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.marginHorizontal.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            AppStrings.needHelpOrSupport,
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.textGray,
              fontSize: AppSizes.fontSizeLarge.sp,
              height: 1.09,
              letterSpacing: 0.36,
            ),
            maxLines: 1,
          ),
          SizedBox(height: AppSizes.spacing8.h),
          Container(
            decoration: BoxDecoration(
              color: AppColors.warningBannerBackground,
              border: Border.all(color: AppColors.cardBorder, width: 1.w),
              borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
            ),
            padding: EdgeInsets.symmetric(vertical: AppSizes.spacing201.h),
            child: Column(
              children: [
                SvgUtils.safeSvg( // Updated SVG usage
                  AppAssets.msg,
                  AppSizes.spacing52.w,
                  AppSizes.spacing43.h,
                ),
                SizedBox(height: AppSizes.spacing12.h),
                AutoSizeText(
                  AppStrings.weAreHereForYou,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.sectionTitle.copyWith(
                    color: AppColors.textGray,
                    fontSize: AppSizes.fontSizeLarge.sp,
                    height: 1.09,
                    letterSpacing: 0.36,
                  ),
                  maxLines: 2,
                ),
                SizedBox(height: AppSizes.spacing131.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.spacing5.w),
                  child: SizedBox(
                    width: double.infinity,
                    height: AppSizes.spacing53.h,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.backgroundLight,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(AppSizes.cardBorderRadius.r),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () {
                        // TODO: implement WhatsApp launch
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgUtils.safeSvg( // Updated SVG usage
                            AppAssets.whatsapp,
                            AppSizes.spacing19_9.w,
                            AppSizes.spacing201.h,
                          ),
                          SizedBox(width: AppSizes.spacing22.w),
                          AutoSizeText(
                            AppStrings.letsTalk,
                            style: AppTextStyles.sectionTitle.copyWith(
                              color: AppColors.textGray,
                              fontSize: AppSizes.fontSizeLarge.sp,
                              height: 1.09,
                              letterSpacing: 0.36,
                            ),
                            maxLines: 1,
                          ),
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