import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/app_sizes.dart';
import 'package:esim_ui8/constants/app_text_styles.dart';
import 'package:esim_ui8/constants/app_fonts.dart';

class InstallationGuideSection extends StatelessWidget {
  const InstallationGuideSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.marginHorizontal.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            AppStrings.learnHowToInstallESim,
            style: AppTextStyles.headerTitleStyle.copyWith(
              height: 1.09,
              fontFamily: AppFonts.afacad,
              letterSpacing: -0.44,
            ),
            maxLines: 1,
          ),
          SizedBox(height: AppSizes.spacing8.h),
          AutoSizeText(
            AppStrings.whatDoYouNeedToDo,
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.textGray,
              fontFamily: AppFonts.afacad,
              fontSize: AppSizes.fontSizeLarge.sp,
              height: 1.09,
              letterSpacing: 0.36,
            ),
            maxLines: 1,
          ),
        ],
      ),
    );
  }
}