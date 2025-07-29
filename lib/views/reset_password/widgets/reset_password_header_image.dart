import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_sizes.dart';
import '../../forgot_password/widgets/header_image.dart';

class ResetPasswordHeaderImage extends StatelessWidget {
  const ResetPasswordHeaderImage({super.key});

  @override
  Widget build(BuildContext context) {
    return HeaderImage(
      backgroundImage: AppAssets.background2,
      foregroundImage: AppAssets.model,
      backgroundWidth: AppSizes.backgroundWidth2,
      backgroundHeight: AppSizes.backgroundHeight2,
      foregroundWidth: AppSizes.womanWidth2,
      foregroundHeight: AppSizes.womanHeight2,
    );
  }
}