// country_item.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_fonts.dart';
import '../../../models/country_model.dart';
import '../../../constants/app_colors.dart';
import '../../../utils/svg_utils.dart';

class CountryItem extends StatelessWidget {
  final Country country;
  const CountryItem({required this.country});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.h,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.countryCardBackground,
          borderRadius: BorderRadius.circular(44.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          children: [
            SvgUtils.safeSvg(
              country.flag,
              38.w,
              38.h,
              fallbackIcon: Icons.flag,
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: AutoSizeText(
                country.name,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: AppFonts.afacad,
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp, // Added .sp
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Icon(Icons.keyboard_arrow_down, size: 24.h), // Added .h
          ],
        ),
      ),
    );
  }
}