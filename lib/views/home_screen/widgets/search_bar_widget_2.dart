// search_bar_widget_2.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;

  const SearchBarWidget({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.marginHorizontal.w),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.countryCardBackground,
          borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
        ),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: AppStrings.searchHint,
            hintStyle: AppTextStyles.filterText.copyWith(
              color: AppColors.textGray,
            ),
            contentPadding: EdgeInsets.symmetric(
              vertical: 16.h,
              horizontal: 16.w,
            ),
            prefixIcon: Padding(
              padding: EdgeInsets.only(left: 12.w, right: 8.w),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 20.w,
                    height: 20.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.greyColor,
                        width: 2.w,
                      ),
                    ),
                  ),
                  SizedBox(width: AppDimens.spaceS.w),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}