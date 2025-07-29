import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';
class NetworkCard extends StatelessWidget {
  const NetworkCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.spacing15.r),
      decoration: BoxDecoration(
        color: AppColors.esimCardBackground,
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius22.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NetworkInfoRow(
            title: AppStrings.networkInfoApn,
            value: AppStrings.apnValue,
          ),
          SizedBox(height: 30.h),
          NetworkInfoRow(
            title: AppStrings.networkInfoName,
            value: AppStrings.networkNameValue,
          ),
          SizedBox(height: 30.h),
          NetworkInfoRow(
            title: AppStrings.dataRoamingTitle,
            value: AppStrings.dataRoamingValue,
          ),
        ],
      ),
    );
  }
}

class NetworkInfoRow extends StatelessWidget {
  final String title;
  final String value;

  const NetworkInfoRow({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          title,
          style: AppTextStyles.bodyTextStyle.copyWith(height: 1.5),
          maxLines: 1,
          presetFontSizes: [
            AppSizes.fontSizeSmall.sp,
            AppSizes.fontSizeSmall.sp - 1,
            AppSizes.fontSizeSmall.sp - 2
          ],
        ),
        SizedBox(height: 10.h),
        AutoSizeText(
          value,
          style: AppTextStyles.bodyTextStyle.copyWith(
            fontSize: AppSizes.fontSizeMedium.sp,
            fontWeight: FontWeight.w500,
            height: 1.1,
          ),
          maxLines: 1,
          presetFontSizes: [
            AppSizes.fontSizeMedium.sp,
            AppSizes.fontSizeMedium.sp - 1,
            AppSizes.fontSizeMedium.sp - 2
          ],
        ),
      ],
    );
  }
}