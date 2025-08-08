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
      borderRadius: BorderRadius.circular(AppDimens.cardRadius.r),
      clipBehavior: Clip.antiAlias,
      child: Container(
        color: bgColor,
        padding: EdgeInsets.symmetric(
          horizontal: AppDimens.paddingMedium.w,
          vertical: AppDimens.paddingSmall.h,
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
                  width: AppDimens.iconSizeMedium.w,
                  height: AppDimens.iconSizeMedium.h,
                ),
                SizedBox(width: AppDimens.spacingMediumSmall.w),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      AppStrings.standardCharter,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: AppDimens.fontSizeSmall.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: AppDimens.spacingXSmall.h),
                    AutoSizeText(
                      AppStrings.transactionDate,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: AppDimens.fontSizeSmall.sp,
                        color: AppColors.textSecondary,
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
                fontSize: AppDimens.fontSizeMediumSmall.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}