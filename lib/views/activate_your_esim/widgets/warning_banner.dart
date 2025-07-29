// widgets/warning_banner.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../utils/svg_utils.dart';


class WarningBanner extends StatelessWidget {
  const WarningBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppSizes.warningBannerHeight.h,
      color: AppColors.warningBannerBackground,
      padding: EdgeInsets.symmetric(horizontal: AppSizes.largePadding.w),
      child: Row(
        children: [
          SvgUtils.safeSvg(
            'assets/images/warning.svg',
            20.w,
            18.h,
            fallbackIcon: Icons.warning,
          ),
          SizedBox(width: AppSizes.spacing13.w),
          Expanded(
            child: AutoSizeText(
              AppStrings.eSimWarningMessage,
              style: TextStyle(
                fontFamily: 'Afacad',
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
                fontSize: AppSizes.fontSizeSmall.sp,
                height: 1,
              ),
              maxLines: 2,
              presetFontSizes: [AppSizes.fontSizeSmall.sp, AppSizes.fontSizeSmall.sp - 1, AppSizes.fontSizeSmall.sp - 2],
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}