import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_colors.dart';
import '../../constants/dimens.dart';
import '../../constants/app_text_styles.dart';

class WarningBanner extends StatelessWidget {
  const WarningBanner({
    super.key,
    required this.message,
    this.backgroundColor = AppColors.warningBanner,
    this.textColor = AppColors.warningText,
    this.iconPath = AppAssets.warning,
    this.iconWidth = AppDimens.iconSizeM,
    this.iconHeight = AppDimens.spacing18,
    this.paddingHorizontal = AppDimens.spacing24,
    this.bannerHeight = AppDimens.warningBannerHeight,
    this.textStyle,
  });

  final String message;
  final Color backgroundColor;
  final Color textColor;
  final String iconPath;
  final double iconWidth;
  final double iconHeight;
  final double paddingHorizontal;
  final double bannerHeight;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: bannerHeight.h,
      color: backgroundColor,
      padding: EdgeInsets.symmetric(horizontal: paddingHorizontal.w),
      child: Row(
        children: [
          SvgPicture.asset(
            iconPath,
            width: iconWidth.w,
            height: iconHeight.h,
          ),
          SizedBox(width: AppDimens.spacing13.w),
          Expanded(
            child: AutoSizeText(
              message,
              style: (textStyle ?? AppTextStyles.bodyTextStyle).copyWith(
                color: textColor,
                height: 1,
              ),
              maxLines: 2,
              presetFontSizes: [
                AppDimens.fontSizeSmall.sp,
                AppDimens.fontSizeSmall.sp - 1,
                AppDimens.fontSizeSmall.sp - 2
              ],
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}