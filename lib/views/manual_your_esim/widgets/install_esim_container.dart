// install_esim_container.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../../constants/app_strings.dart';
import 'info_row.dart';

class InstallEsimContainer extends StatelessWidget {
  const InstallEsimContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(
        vertical: AppDimens.spacing15.h,
        horizontal: AppDimens.pageHorizontalPadding.w,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            AppStrings.installESimTitle,
            style: TextStyle(
              fontFamily: AppFonts.afacad,
              color: AppColors.textDark,
              fontSize: AppDimens.fontSizeL.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4.sp,
              height: 1.1,
            ),
            maxLines: 1,
            presetFontSizes: [18, 17, 16].map((e) => e.sp).toList(),
          ),
          SizedBox(height: AppDimens.spacing22.h),
          Container(
            width: double.infinity,
            height: 160.h,
            decoration: BoxDecoration(
              color: AppColors.esimCardBackground,
              borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
            ),
            padding: EdgeInsets.all(AppDimens.spacing15.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const InfoRow(
                  title: AppStrings.addressLabel,
                  value: 'consumer.sim global',
                ),
                SizedBox(height: 18.h),
                const InfoRow(
                  title: AppStrings.activationCodeLabel,
                  value: '534645656453343545345345345',
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}