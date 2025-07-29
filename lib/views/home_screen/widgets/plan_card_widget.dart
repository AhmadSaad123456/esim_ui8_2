// plan_card_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../utils/image_utils.dart';

class PlanCard extends StatelessWidget {
  final String provider;
  final String country;
  final String dataInfo;
  final String validity;
  final String price;
  final Color backgroundColor;
  final String? providerImagePath;

  const PlanCard({
    super.key,
    required this.provider,
    required this.country,
    required this.dataInfo,
    required this.validity,
    required this.price,
    this.backgroundColor = const Color(0xFFD8ECF7),
    this.providerImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 351.w,
      height: 150.h,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.cardBorder,
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(12.r),
          color: backgroundColor,
        ),
        padding: EdgeInsets.all(12.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    ImageUtils.safeImage(
                      providerImagePath,
                      24.w,
                      24.h,
                      fallbackIcon: Icons.signal_cellular_alt,
                    ),
                    SizedBox(width: 8.w),
                    AutoSizeText(
                      provider,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.afacad,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                        fontSize: 13.sp, // Added .sp
                      ),
                    ),
                  ],
                ),
                AutoSizeText(
                  country,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: AppFonts.afacad,
                    fontSize: 15.sp, // Added .sp
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            SizedBox(height: 30.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      dataInfo,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.afacad,
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp, // Added .sp
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    AutoSizeText(
                      validity,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.afacad,
                        fontWeight: FontWeight.w400,
                        fontSize: 13.sp, // Added .sp
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                AutoSizeText(
                  price,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: AppFonts.afacad,
                    fontSize: 27.sp, // Added .sp
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}