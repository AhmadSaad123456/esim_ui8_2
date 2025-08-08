// header_image.dart
import 'package:flutter/material.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/dimens.dart'; // Updated import
import 'woman_image.dart';

class HeaderImage extends StatelessWidget {
  const HeaderImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: AppDimens.backgroundWidth,
        height: AppDimens.backgroundHeight,
        child: Stack(
          children: [
            Image.asset(
              AppAssets.background,
              width: AppDimens.backgroundWidth,
              height: AppDimens.backgroundHeight,
              fit: BoxFit.contain,
            ),
            const Align(
              alignment: Alignment.center,
              child: WomanImage(),
            ),
          ],
        ),
      ),
    );
  }
}