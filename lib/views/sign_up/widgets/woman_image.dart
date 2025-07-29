import 'package:flutter/material.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_sizes.dart';

class WomanImage extends StatelessWidget {
  const WomanImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.woman,
      width: AppSizes.womanWidth,
      height: AppSizes.womanHeight,
      fit: BoxFit.contain,
    );
  }
}