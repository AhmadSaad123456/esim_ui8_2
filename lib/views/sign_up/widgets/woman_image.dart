// woman_image.dart
import 'package:flutter/material.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/dimens.dart'; // Updated import

class WomanImage extends StatelessWidget {
  const WomanImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.woman,
      width: AppDimens.womanWidth,
      height: AppDimens.womanHeight,
      fit: BoxFit.contain,
    );
  }
}