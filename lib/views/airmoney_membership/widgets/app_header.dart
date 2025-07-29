// app_header.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';

class AppHeader extends StatelessWidget {
  final VoidCallback onBackPressed;

  const AppHeader({
    super.key,
    required this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: AppSizes.headerTopPadding.h,
        bottom: AppSizes.headerBottomPadding.h,
      ),
      child: Row(
        children: [
          SizedBox(width: AppSizes.paddingHeaderHorizontal.w),
          GestureDetector(
            onTap: onBackPressed,
            child: Icon(
              Icons.arrow_back,
              size: AppSizes.headerIconSize.w,
              color: AppColors.textPrimary,
            ),
          ),
          Expanded(
            child: Center(
              child: AutoSizeText(
                AppStrings.airmoneyTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Afacad',
                  color: AppColors.textPrimary,
                  fontSize: AppSizes.fontSizeXLarge.sp,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}