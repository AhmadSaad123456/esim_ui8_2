// widgets/saved_cards_description_text.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class SavedCardsDescriptionText extends StatelessWidget {
  const SavedCardsDescriptionText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.savedCardsDescriptionHorizontalPadding.w),
      child: Text(
        AppStrings.noSavedCardsDescription,
        style: TextStyle(
          color: AppColors.descriptionTextColor,
          fontSize: AppDimens.bodyTextSize.sp,
          fontFamily: 'Afacad',
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}