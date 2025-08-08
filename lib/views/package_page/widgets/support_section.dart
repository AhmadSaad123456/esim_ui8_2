import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:esim_ui8/constants/app_assets.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/dimens.dart';
import 'package:esim_ui8/constants/app_text_styles.dart';
import 'package:esim_ui8/utils/svg_utils.dart';

class SupportSection extends StatelessWidget {
  const SupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.marginHorizontal.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            AppStrings.needHelpOrSupport,
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.textGray,
              fontSize: AppDimens.fontSizeLarge.sp,
              height: 1.09,
              letterSpacing: 0.36,
            ),
            maxLines: 1,
          ),
          SizedBox(height: AppDimens.spacing8.h),
          Container(
            decoration: BoxDecoration(
              color: AppColors.warningBannerBackground,
              border: Border.all(color: AppColors.cardBorder, width: 1.w),
              borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
            ),
            padding: EdgeInsets.symmetric(vertical: AppDimens.spacing201.h),
            child: Column(
              children: [
                SvgUtils.safeSvg(
                  AppAssets.msg,
                  AppDimens.spacing52.w,
                  AppDimens.spacing43.h,
                ),
                SizedBox(height: AppDimens.spacing12.h),
                AutoSizeText(
                  AppStrings.weAreHereForYou,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.sectionTitle.copyWith(
                    color: AppColors.textGray,
                    fontSize: AppDimens.fontSizeMediumSmall.sp,
                    height: 1.09,
                    letterSpacing: 0.36,
                  ),
                  maxLines: 2,
                ),
                SizedBox(height: AppDimens.spacing131.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppDimens.spacing5.w),
                  child: SizedBox(
                    width: double.infinity,
                    height: AppDimens.spacing53.h,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.backgroundLight,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(AppDimens.cardBorderRadius.r),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () {
                        // TODO: implement WhatsApp launch
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgUtils.safeSvg(
                            AppAssets.whatsapp,
                            AppDimens.spacing19_9.w,
                            AppDimens.spacing201.h,
                          ),
                          SizedBox(width: AppDimens.spacing22.w),
                          AutoSizeText(
                            AppStrings.letsTalk,
                            style: AppTextStyles.sectionTitle.copyWith(
                              color: AppColors.textGray,
                              fontSize: AppDimens.fontSizeMediumSmall.sp,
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