import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class VoucherSection extends StatelessWidget {
  const VoucherSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimens.marginHorizontal.w,
        vertical: AppDimens.marginVertical.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.voucherPrompt,
            style: TextStyle(
              fontFamily: 'Afacad',
              color: AppColors.textPrimary,
              fontSize: AppDimens.fontSizeL.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppDimens.spaceS.h),
          Text(
            AppStrings.voucherDetails,
            style: TextStyle(
              fontFamily: 'Afacad',
              color: AppColors.textGray,
              fontSize: AppDimens.fontSizeExtraSmall.sp,
            ),
          ),
        ],
      ),
    );
  }
}