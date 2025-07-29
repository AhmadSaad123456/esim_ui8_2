// widgets/network_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import 'network_info_row.dart';

class NetworkCard extends StatelessWidget {
  const NetworkCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.paddingSmall.r),
      decoration: BoxDecoration(
        color: AppColors.countryCardBackground,
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NetworkInfoRow(title: AppStrings.apnTitle, value: AppStrings.apnValue),
          SizedBox(height: AppSizes.mediumSpacing.h),
          NetworkInfoRow(title: AppStrings.networkNameTitle, value: AppStrings.networkNameValue),
          SizedBox(height: AppSizes.mediumSpacing.h),
          NetworkInfoRow(title: AppStrings.dataRoamingTitle, value: AppStrings.dataRoamingValue),
        ],
      ),
    );
  }
}