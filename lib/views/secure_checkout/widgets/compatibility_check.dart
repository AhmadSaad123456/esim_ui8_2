// compatibility_check.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_assets.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:esim_ui8/constants/dimens.dart';

class CompatibilityCheck extends StatelessWidget {
  final bool isChecked;
  final ValueChanged<bool?> onChanged;

  const CompatibilityCheck({
    super.key,
    required this.isChecked,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: isChecked,
          onChanged: onChanged,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        SizedBox(width: AppDimens.spaceS.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoSizeText(
                AppStrings.deviceCompatibilityNotice,
                maxLines: 2,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: AppDimens.fontSizeS.sp,
                  fontFamily: AppAssets.afacadFont,
                ),
              ),
              SizedBox(height: AppDimens.spaceS.h),
              AutoSizeText(
                AppStrings.learnMore,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: AppDimens.fontSizeL.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppAssets.afacadFont,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}