// network_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../../constants/app_strings.dart';
import 'network_info_row.dart';

class NetworkCard extends StatelessWidget {
  const NetworkCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimens.spacing15.r),
      decoration: BoxDecoration(
        color: AppColors.esimCardBackground,
        borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const NetworkInfoRow(
            title: AppStrings.apnTitle,
            value: AppStrings.apnValue,
          ),
          SizedBox(height: AppDimens.spaceM.h),
          const NetworkInfoRow(
            title: AppStrings.networkNameTitle,
            value: AppStrings.networkNameValue,
          ),
          SizedBox(height: AppDimens.spaceM.h),
          const NetworkInfoRow(
            title: AppStrings.dataRoamingTitle,
            value: AppStrings.dataRoamingValue,
          ),
        ],
      ),
    );
  }
}