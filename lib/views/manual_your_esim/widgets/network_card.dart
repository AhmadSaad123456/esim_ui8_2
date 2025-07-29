import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import 'network_info_row.dart';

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
          const NetworkInfoRow(
            title: AppStrings.apnTitle,
            value: AppStrings.apnValue,
          ),
          SizedBox(height: AppSizes.spacing16.h),
          const NetworkInfoRow(
            title: AppStrings.networkNameTitle,
            value: AppStrings.networkNameValue,
          ),
          SizedBox(height: AppSizes.spacing16.h),
          const NetworkInfoRow(
            title: AppStrings.dataRoamingTitle,
            value: AppStrings.dataRoamingValue,
          ),
        ],
      ),
    );
  }
}