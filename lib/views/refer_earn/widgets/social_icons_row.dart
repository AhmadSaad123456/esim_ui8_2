import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';
import 'social_icon.dart';

class SocialIconsRow extends StatelessWidget {
  final VoidCallback onWhatsAppPressed;
  final VoidCallback onFacebookPressed;
  final VoidCallback onMessengerPressed;

  const SocialIconsRow({
    super.key,
    required this.onWhatsAppPressed,
    required this.onFacebookPressed,
    required this.onMessengerPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.paddingMedium),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SocialIcon(
            assetPath: AppAssets.whatsapp,
            onPressed: onWhatsAppPressed,
            semanticLabel: AppStrings.whatsappPressed,
          ),
          SizedBox(width: AppDimens.spacingExtraLarge),
          SocialIcon(
            assetPath: AppAssets.facebook,
            onPressed: onFacebookPressed,
            semanticLabel: AppStrings.facebookPressed,
          ),
          SizedBox(width: AppDimens.spacingExtraLarge),
          SocialIcon(
            assetPath: AppAssets.messenger,
            onPressed: onMessengerPressed,
            semanticLabel: AppStrings.messengerPressed,
          ),
        ],
      ),
    );
  }
}