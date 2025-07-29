import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class TransactionCard extends StatelessWidget {
  final Color bgColor;
  final String iconType;

  const TransactionCard({
    super.key,
    required this.bgColor,
    required this.iconType,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      clipBehavior: Clip.antiAlias,
      child: Container(
        color: bgColor,
        padding: EdgeInsets.symmetric(
          horizontal: AppDimens.cardPadding.horizontal,
          vertical: 8.h,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  iconType == 'download'
                      ? 'assets/images/arrow_1.svg'
                      : 'assets/images/arrow_2.svg',
                  width: 18.w,
                  height: 18.h,
                ),
                SizedBox(width: 10.w),
                AppDimens.smallSpacer,
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      AppStrings.standardCharter,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.cardText,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    AutoSizeText(
                      AppStrings.transactionDate,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            AutoSizeText(
              AppStrings.transactionAmount,
              maxLines: 1,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.cardText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}