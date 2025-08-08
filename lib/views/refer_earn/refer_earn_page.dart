import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/dimens.dart';
import '../base_screen/base_screen.dart';
import 'widgets/learn_more_button.dart';
import 'widgets/referral_code_field.dart';
import 'widgets/share_button.dart';
import 'widgets/divider_with_text.dart';
import 'widgets/social_icons_row.dart';

class ReferEarn extends StatefulWidget {
  const ReferEarn({super.key});

  @override
  ReferEarnState createState() => ReferEarnState();
}

class ReferEarnState extends State<ReferEarn> {
  final TextEditingController _referralCodeController = TextEditingController(
    text: AppStrings.sampleReferralCode,
  );

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: _referralCodeController.text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppStrings.referralCopied)),
    );
  }

  @override
  void dispose() {
    _referralCodeController.dispose();
    super.dispose();
  }

  Widget _buildMainContent() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.referralOffer,
            style: TextStyle(
              fontFamily: 'Afacad',
              color: Colors.black,
              fontSize: AppDimens.fontSizeMedium.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppDimens.spacingMedium),
          LearnMoreButton(
            onPressed: () => print(AppStrings.learnMorePressed),
          ),
          SizedBox(height: AppDimens.spacingLarge),
          Text(
            AppStrings.shareYourCode,
            style: TextStyle(
              fontFamily: 'Afacad',
              color: AppColors.textColor,
              fontSize: AppDimens.fontSizeMedium.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppDimens.spacingXSmall),
          Text(
            AppStrings.referralDescription,
            style: TextStyle(
              fontFamily: 'Afacad',
              color: AppColors.subTextColor,
              fontSize: AppDimens.fontSizeSmall.sp,
            ),
          ),
          SizedBox(height: AppDimens.spacingLarge),
          GestureDetector(
            onTap: () => print(AppStrings.termsPressed),
            child: Text(
              AppStrings.termsAndConditions,
              style: TextStyle(
                fontFamily: 'Afacad',
                color: AppColors.textColor,
                fontSize: AppDimens.fontSizeExtraSmall.sp,
              ),
            ),
          ),
          SizedBox(height: AppDimens.spacingLarge),
          ReferralCodeField(
            controller: _referralCodeController,
            onCopyPressed: _copyToClipboard,
          ),
          SizedBox(height: AppDimens.spacingLarge),
          ShareButton(
            onPressed: () => print(AppStrings.shareNowPressed),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: AppStrings.referAndEarn,
      backgroundColor: AppColors.white,
      toolbarPadding: EdgeInsets.fromLTRB(
        AppDimens.paddingMedium,
        AppDimens.toolbarTopPadding,
        AppDimens.paddingMedium,
        AppDimens.toolbarBottomPadding,
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppDimens.screenTopPadding),
            _buildMainContent(),
            SizedBox(height: 30),
            const DividerWithText(),
            SizedBox(height: AppDimens.spacingSmall),
            SocialIconsRow(
              onWhatsAppPressed: () => print(AppStrings.whatsappPressed),
              onFacebookPressed: () => print(AppStrings.facebookPressed),
              onMessengerPressed: () => print(AppStrings.messengerPressed),
            ),
          ],
        ),
      ),
    );
  }
}