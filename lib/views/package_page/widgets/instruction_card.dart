import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/dimens.dart';
import 'package:esim_ui8/constants/app_text_styles.dart';
import 'package:esim_ui8/constants/app_fonts.dart';
import 'package:esim_ui8/utils/svg_utils.dart';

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
        height: AppDimens.spacing125.h,
        margin: EdgeInsets.only(bottom: AppDimens.spacing12.h),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          border: Border.all(color: AppColors.cardBorder, width: 1.w),
          borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 26.10,
              offset: Offset(0, 6),
            )],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimens.spacing23.w),
          child: Row(
            children: [
              Container(
                width: 35.w,
                height: AppDimens.spacing125.h,
                padding: EdgeInsets.only(bottom: AppDimens.spacing601.h),
                alignment: Alignment.bottomCenter,
                child: SvgUtils.safeSvg(
                  item.icon,
                  AppDimens.iconWidth.w,
                  AppDimens.iconWidth.h,
                ),
              ),
              SizedBox(width: AppDimens.spacing16.w),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      item.title,
                      style: AppTextStyles.sectionTitle.copyWith(
                        color: AppColors.textGray,
                        fontSize: AppDimens.fontSizeLarge.sp,
                        fontFamily: AppFonts.afacad,
                        height: 1.09,
                        letterSpacing: 0.36,
                      ),
                      maxLines: 1,
                    ),
                    SizedBox(height: AppDimens.spacing9.h),
                    AutoSizeText(
                      item.description,
                      style: AppTextStyles.bodyTextStyle.copyWith(
                        fontSize: AppDimens.fontSizeExtraSmall.sp,
                        fontFamily: AppFonts.afacad,
                        height: 1.5,
                        letterSpacing: 0.28,
                      ),
                      maxLines: 3,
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