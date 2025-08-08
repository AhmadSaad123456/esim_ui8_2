// esim_tab_bar.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';

class EsimTabBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  const EsimTabBar({
    super.key,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.marginHorizontal.w),
      child: Row(
        children: [
          _buildTab(0, AppStrings.currentESims),
          SizedBox(width: AppDimens.spacing21.w),
          _buildTab(1, AppStrings.archivedESims),
        ],
      ),
    );
  }

  Widget _buildTab(int index, String text) {
    return Expanded(
      child: InkWell(
        onTap: () => onTabChanged(index),
        child: Container(
          height: 48.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
            color: selectedIndex == index
                ? AppColors.esimCardBackground
                : AppColors.scaffoldBackground,
          ),
          child: Center(
            child: Text(
              text,
              style: AppTextStyles.tabTextStyle.copyWith(
                fontSize: AppDimens.fontSizeS.sp,
                color: selectedIndex == index
                    ? AppColors.textGray
                    : AppColors.secondaryText,
              ),
            ),
          ),
        ),
      ),
    );
  }
}