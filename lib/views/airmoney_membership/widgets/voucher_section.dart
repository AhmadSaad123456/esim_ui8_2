// voucher_section.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';

class VoucherSection extends StatelessWidget {
  const VoucherSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.marginHorizontal.w,
        vertical: AppSizes.marginVertical.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.voucherPrompt,
            style: TextStyle(
              fontFamily: 'Afacad',
              color: AppColors.textPrimary,
              fontSize: AppSizes.fontSizeLarge.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppSizes.smallPadding.h),
          Text(
            AppStrings.voucherDetails,
            style: TextStyle(
              fontFamily: 'Afacad',
              color: AppColors.textGray,
              fontSize: AppSizes.fontSizeSmall.sp,
            ),
          ),
        ],
      ),
    );
  }
}