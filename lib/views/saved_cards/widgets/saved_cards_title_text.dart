// widgets/saved_cards_title_text.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class SavedCardsTitleText extends StatelessWidget {
  const SavedCardsTitleText({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppDimens.savedCardsTitleBottomMargin.h),
      child: Text(
        AppStrings.noSavedCardsTitle,
        style: TextStyle(
          color: AppColors.titleTextColor,
          fontSize: AppDimens.titleTextSize.sp,
          fontWeight: FontWeight.bold,
          fontFamily: 'Afacad',
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}