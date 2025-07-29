import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_assets.dart';

class VideoPlayer extends StatelessWidget {
  const VideoPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: AppSizes.videoPlayerWidth.w,
            height: AppSizes.videoPlayerHeight.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.spacing16.r),
              image: const DecorationImage(
                image: AssetImage(AppAssets.iphone),
                fit: BoxFit.contain,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.35),
                  offset: Offset(AppSizes.cardShadowOffset, AppSizes.spacing15),
                  blurRadius: AppSizes.cardShadowBlur,
                  spreadRadius: AppSizes.cardShadowSpread,
                ),
              ],
            ),
          ),
          Container(
            width: AppSizes.playButtonSize.w,
            height: AppSizes.playButtonSize.h,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppSizes.playButtonRadius.r),
            ),
            clipBehavior: Clip.antiAlias,
            child: Center(
              child: SvgPicture.asset(
                AppAssets.start,
                width: AppSizes.playIconSize.w,
                height: AppSizes.spacing15.h,
              ),
            ),
          )
        ],
      ),
    );
  }
}