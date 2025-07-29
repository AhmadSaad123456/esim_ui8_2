import 'package:flutter/material.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_sizes.dart';
import 'woman_image.dart';

class HeaderImage extends StatelessWidget {
  const HeaderImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: AppSizes.backgroundWidth,
        height: AppSizes.backgroundHeight,
        child: Stack(
          children: [
            Image.asset(
              AppAssets.background,
              width: AppSizes.backgroundWidth,
              height: AppSizes.backgroundHeight,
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