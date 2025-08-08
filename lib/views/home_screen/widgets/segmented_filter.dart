// segmented_filter.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';

class SegmentedFilter extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  static const List<String> filterTypes = [
    AppStrings.local,
    AppStrings.regional,
    AppStrings.global,
  ];

  const SegmentedFilter({
    Key? key,
    required this.selectedIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppDimens.marginHorizontal.w),
      height: 48.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filterTypes.length,
        itemBuilder: (_, index) {
          final isSelected = index == selectedIndex;
          return Padding(
            padding: EdgeInsets.only(
              right: index < filterTypes.length - 1 ? AppDimens.spaceS.w : 0,
            ),
            child: InkWell(
              onTap: () => onTap(index),
              borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
              child: Container(
                width: 108.w,
                height: 48.h,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.countryCardBackground : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  filterTypes[index],
                  style: AppTextStyles.filterText.copyWith(
                    color: isSelected ? AppColors.textPrimary : AppColors.greyColor,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}