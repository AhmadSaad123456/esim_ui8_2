// widgets/saved_cards_body_content.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/dimens.dart';
import 'saved_cards_illustration.dart';
import 'saved_cards_title_text.dart';
import 'saved_cards_description_text.dart';

class SavedCardsBodyContent extends StatelessWidget {
  const SavedCardsBodyContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SavedCardsIllustration(),
          const SavedCardsTitleText(),
          const SavedCardsDescriptionText(),
          SizedBox(height: AppDimens.savedCardsButtonTopMargin.h),
        ],
      ),
    );
  }
}