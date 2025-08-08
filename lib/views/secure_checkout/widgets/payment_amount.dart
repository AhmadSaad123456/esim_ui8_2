// payment_amount.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/constants/app_assets.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:esim_ui8/constants/dimens.dart';

class PaymentAmount extends StatelessWidget {
  const PaymentAmount({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          AppStrings.amountToBePaid,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: AppDimens.fontSizeS.sp,
            fontFamily: AppAssets.afacadFont,
          ),
        ),
        SizedBox(height: AppDimens.spacing10.h),
        AutoSizeText(
          AppStrings.totalPrice324,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: AppDimens.fontSizeXXL.sp,
            fontWeight: FontWeight.bold,
            fontFamily: AppAssets.afacadFont,
          ),
        ),
      ],
    );
  }
}