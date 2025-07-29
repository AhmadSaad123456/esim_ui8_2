import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/app_sizes.dart';
import 'package:esim_ui8/constants/app_text_styles.dart';
import 'package:esim_ui8/constants/app_fonts.dart';
import 'package:esim_ui8/utils/svg_utils.dart'; // Added import

class InstructionItem {
  final String title;
  final String description;
  final String icon;
  final VoidCallback action;

  InstructionItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.action,
  });
}

class InstructionCard extends StatelessWidget {
  final InstructionItem item;

  const InstructionCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.action,
      child: Container(
        height: AppSizes.spacing125.h,
        margin: EdgeInsets.only(bottom: AppSizes.spacing12.h),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          border: Border.all(color: AppColors.cardBorder, width: 1.w),
          borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 26.10,
              offset: Offset(0, 6),
            )],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.spacing23.w),
          child: Row(
            children: [
              Container(
                width: 35.w,
                height: AppSizes.spacing125.h,
                padding: EdgeInsets.only(bottom: AppSizes.spacing601.h),
                alignment: Alignment.bottomCenter,
                child: SvgUtils.safeSvg( // Updated SVG usage
                  item.icon,
                  AppSizes.iconWidth.w,
                  AppSizes.iconWidth.h,
                ),
              ),
              SizedBox(width: AppSizes.spacing16.w),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      item.title,
                      style: AppTextStyles.sectionTitle.copyWith(
                        color: AppColors.textGray,
                        fontSize: AppSizes.fontSizeLarge.sp,
                        fontFamily: AppFonts.afacad,
                        height: 1.09,
                        letterSpacing: 0.36,
                      ),
                      maxLines: 1,
                    ),
                    SizedBox(height: AppSizes.spacing9.h),
                    AutoSizeText(
                      item.description,
                      style: AppTextStyles.bodyTextStyle.copyWith(
                        fontSize: AppSizes.fontSizeSmall.sp,
                        fontFamily: AppFonts.afacad,
                        height: 1.5,
                        letterSpacing: 0.28,
                      ),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}