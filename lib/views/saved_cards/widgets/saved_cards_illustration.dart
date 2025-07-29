// widgets/saved_cards_illustration.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/dimens.dart';

class SavedCardsIllustration extends StatelessWidget {
  const SavedCardsIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppDimens.savedCardsIllustrationBottomMargin.h),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimens.zeroRadius),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                AppAssets.background1,
                width: AppDimens.illustrationBackgroundWidth.w,
                height: AppDimens.illustrationBackgroundHeight.h,
                fit: BoxFit.contain,
              ),
              Image.asset(
                AppAssets.woman,
                width: AppDimens.illustrationWomanWidth.w,
                height: AppDimens.illustrationWomanHeight.h,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}