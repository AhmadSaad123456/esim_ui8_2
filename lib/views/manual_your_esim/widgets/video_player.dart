// video_player.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart'; // Updated import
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
            width: AppDimens.videoPlayerWidth.w,
            height: AppDimens.videoPlayerHeight.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimens.spaceM.r),
              image: const DecorationImage(
                image: AssetImage(AppAssets.iphone),
                fit: BoxFit.contain,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.35),
                  offset: Offset(AppDimens.cardShadowOffset, AppDimens.spacing15),
                  blurRadius: AppDimens.cardShadowBlur,
                  spreadRadius: AppDimens.cardShadowSpread,
                ),
              ],
            ),
          ),
          Container(
            width: AppDimens.playButtonSize.w,
            height: AppDimens.playButtonSize.h,
            decoration: BoxDecoration(
              color: AppColors.backgroundLight,
              borderRadius: BorderRadius.circular(AppDimens.playButtonRadius.r),
            ),
            clipBehavior: Clip.antiAlias,
            child: Center(
              child: SvgPicture.asset(
                AppAssets.start,
                width: AppDimens.playIconSize.w,
                height: AppDimens.spacing15.h,
              ),
            ),
          )
        ],
      ),
    );
  }
}