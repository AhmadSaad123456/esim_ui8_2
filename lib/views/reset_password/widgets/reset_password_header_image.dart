import 'package:flutter/material.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../forgot_password/widgets/header_image.dart';

class ResetPasswordHeaderImage extends StatelessWidget {
  const ResetPasswordHeaderImage({super.key});

  @override
  Widget build(BuildContext context) {
    return HeaderImage(
      backgroundImage: AppAssets.background2,
      foregroundImage: AppAssets.model,
      backgroundWidth: AppDimens.backgroundWidth2, // 264.77
      backgroundHeight: AppDimens.backgroundHeight2, // 198.49
      foregroundWidth: AppDimens.womanWidth2, // 204.0
      foregroundHeight: AppDimens.womanHeight2, // 224.0
    );
  }
}