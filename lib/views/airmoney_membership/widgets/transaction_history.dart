// transaction_history.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';

class TransactionHistory extends StatelessWidget {
  const TransactionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSizes.marginHorizontal.w,
        bottom: AppSizes.historyBottomPadding.h,
        top: AppSizes.historyTopPadding.w,
      ),
      child: Text(
        AppStrings.transactionHistory,
        style: TextStyle(
          fontFamily: 'Afacad',
          color: AppColors.textGray,
          fontSize: AppSizes.fontSizeSmall.sp,
        ),
      ),
    );
  }
}