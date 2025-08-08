import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/dimens.dart'; // Updated import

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
        width: AppDimens.backgroundWidth,
        height: AppDimens.backgroundHeight,
        child: Stack(
          children: [
            Image.asset(
              backgroundAsset,
              width: AppDimens.backgroundWidth,
              height: AppDimens.backgroundHeight,
              fit: BoxFit.contain,
            ),
            Align(
              alignment: Alignment.center,
              child: Image.asset(
                foregroundAsset,
                width: AppDimens.womanWidth,
                height: AppDimens.womanHeight,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}