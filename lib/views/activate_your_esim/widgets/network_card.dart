import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';
import 'network_info_row.dart';

class NetworkCard extends StatelessWidget {
  const NetworkCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimens.spaceS.r),
      decoration: BoxDecoration(
        color: AppColors.countryCardBackground,
        borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NetworkInfoRow(title: AppStrings.apnTitle, value: AppStrings.apnValue),
          SizedBox(height: AppDimens.spaceM.h),
          NetworkInfoRow(title: AppStrings.networkNameTitle, value: AppStrings.networkNameValue),
          SizedBox(height: AppDimens.spaceM.h),
          NetworkInfoRow(title: AppStrings.dataRoamingTitle, value: AppStrings.dataRoamingValue),
        ],
      ),
    );
  }
}