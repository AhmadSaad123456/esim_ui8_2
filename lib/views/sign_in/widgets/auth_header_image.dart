import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_sizes.dart';

class AuthHeaderImage extends StatelessWidget {
  final String backgroundAsset;
  final String foregroundAsset;

  const AuthHeaderImage({
    super.key,
    required this.backgroundAsset,
    required this.foregroundAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: AppSizes.backgroundWidth,
        height: AppSizes.backgroundHeight,
        child: Stack(
          children: [
            Image.asset(
              backgroundAsset,
              width: AppSizes.backgroundWidth,
              height: AppSizes.backgroundHeight,
              fit: BoxFit.contain,
            ),
            Align(
              alignment: Alignment.center,
              child: Image.asset(
                foregroundAsset,
                width: AppSizes.womanWidth,
                height: AppSizes.womanHeight,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}