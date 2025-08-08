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
      margin: EdgeInsets.only(bottom: AppDimens.spacing32.h), // Updated
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(0), // Zero radius
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                AppAssets.background1,
                width: AppDimens.backgroundWidth.w, // Updated
                height: AppDimens.backgroundHeight.h, // Updated
                fit: BoxFit.contain,
              ),
              Image.asset(
                AppAssets.woman,
                width: AppDimens.womanWidth.w, // Updated
                height: AppDimens.womanHeight.h, // Updated
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}