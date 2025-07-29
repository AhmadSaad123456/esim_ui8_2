// widgets/video_player_with_play_button.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_sizes.dart';
import '../../../utils/image_utils.dart';
import '../../../utils/svg_utils.dart';

class VideoPlayerWithPlayButton extends StatelessWidget {
  const VideoPlayerWithPlayButton({super.key});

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
              borderRadius: BorderRadius.circular(AppSizes.detailsCardBorderRadius.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.35),
                  offset: Offset(AppSizes.cardShadowOffset, AppSizes.cardShadowBlur),
                  blurRadius: AppSizes.cardShadowBlur,
                  spreadRadius: AppSizes.cardShadowSpread,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.detailsCardBorderRadius.r),
              child: ImageUtils.safeImage(
                'assets/images/iphone.png',
                AppSizes.videoPlayerWidth.w,
                AppSizes.videoPlayerHeight.h,
              ),
            ),
          ),
          Container(
            width: AppSizes.playButtonSize.w,
            height: AppSizes.playButtonSize.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSizes.playButtonRadius.r),
            ),
            clipBehavior: Clip.antiAlias,
            child: Center(
              child: SvgUtils.safeSvg(
                'assets/images/start.svg',
                12.5.w,
                15.h,
                fallbackIcon: Icons.play_arrow,
              ),
            ),
          )
        ],
      ),
    );
  }
}