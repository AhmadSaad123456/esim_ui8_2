import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/dimens.dart';
import 'package:esim_ui8/constants/app_assets.dart';

class AppHeader extends StatelessWidget {
  final String title;
  final VoidCallback onBackPressed;
  final EdgeInsetsGeometry? padding;
  final double? iconSize;
  final Color? iconColor;
  final TextStyle? textStyle;
  final Widget? trailingWidget;

  const AppHeader({
    super.key,
    required this.title,
    required this.onBackPressed,
    this.padding,
    this.iconSize,
    this.iconColor,
    this.textStyle,
    this.trailingWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.symmetric(
        horizontal: AppDimens.spacing20.w,
        vertical: AppDimens.spacing13.h,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onBackPressed,
            child: Padding(
              padding: EdgeInsets.all(8.w), // Using direct value since constant missing
              child: Icon(
                Icons.arrow_back,
                size: iconSize ?? AppDimens.iconSizeM.w,
                color: iconColor ?? AppColors.textPrimary,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: AutoSizeText(
                title,
                style: textStyle ?? TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: AppDimens.fontSizeXL.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppAssets.afacadFont,
                ),
                maxLines: 1,
              ),
            ),
          ),
          trailingWidget ?? SizedBox(width: iconSize ?? AppDimens.iconSizeM.w),
        ],
      ),
    );
  }
}