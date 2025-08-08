// header_image.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/dimens.dart';

class HeaderImage extends StatelessWidget {
  final String backgroundImage;
  final String foregroundImage;
  final double backgroundWidth;
  final double backgroundHeight;
  final double foregroundWidth;
  final double foregroundHeight;

  const HeaderImage({
    super.key,
    required this.backgroundImage,
    required this.foregroundImage,
    required this.backgroundWidth,
    required this.backgroundHeight,
    required this.foregroundWidth,
    required this.foregroundHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: backgroundWidth,
        height: backgroundHeight,
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                backgroundImage,
                width: backgroundWidth,
                height: backgroundHeight,
                fit: BoxFit.contain,
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Image.asset(
                foregroundImage,
                width: foregroundWidth,
                height: foregroundHeight,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}