import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';
class DividerWithText extends StatelessWidget {
  const DividerWithText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimens.spacingMedium),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Divider(color: AppColors.dividerColor, thickness: 1),
          Container(
            color: AppColors.white,
            padding: EdgeInsets.symmetric(horizontal: AppDimens.paddingSmall),
            child: Text(
              AppStrings.orShareWith,
              style: TextStyle(
                fontFamily: 'Afacad',
                color: AppColors.subTextColor,
                fontSize: AppDimens.fontSizeExtraSmall.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}