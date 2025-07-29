import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_assets.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import '../../../constants/dimens.dart';

class AppHeader extends StatelessWidget {
  final String title;
  final VoidCallback onBackPressed;

  const AppHeader({
    super.key,
    required this.title,
    required this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppDimens.padding20.w,
        top: AppDimens.padding13.h,
        bottom: AppDimens.padding40.h,
        right: AppDimens.padding20.w,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onBackPressed,
            child: Icon(
              Icons.arrow_back,
              size: AppDimens.icon24.w,
              color: AppColors.textPrimary,
            ),
          ),
          Expanded(
            child: Center(
              child: AutoSizeText(
                title,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: AppDimens.font22.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppAssets.afacadFont,
                ),
              ),
            ),
          ),
          SizedBox(width: AppDimens.space24.w),
        ],
      ),
    );
  }
}