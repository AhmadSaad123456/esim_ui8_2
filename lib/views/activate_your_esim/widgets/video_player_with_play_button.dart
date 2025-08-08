import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/dimens.dart';
import '../../../utils/image_utils.dart';
import '../../../utils/svg_utils.dart';

class VideoPlayerWithPlayButton extends StatelessWidget {
  // Video-specific dimensions (not suitable for global constants)
  static const double _videoPlayerWidth = 128.15;
  static const double _videoPlayerHeight = 269.2;
  static const double _playButtonSize = 38.0;
  static const double _playButtonRadius = 19.0;
  static const double _playIconWidth = 12.5;
  static const double _playIconHeight = 15.0;

  const VideoPlayerWithPlayButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: _videoPlayerWidth.w,
            height: _videoPlayerHeight.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimens.radiusL.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.35),
                  offset: Offset(AppDimens.cardShadowOffset, AppDimens.cardShadowBlur),
                  blurRadius: AppDimens.cardShadowBlur,
                  spreadRadius: AppDimens.cardShadowSpread,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppDimens.radiusL.r),
              child: ImageUtils.safeImage(
                'assets/images/iphone.png',
                _videoPlayerWidth.w,
                _videoPlayerHeight.h,
              ),
            ),
          ),
          Container(
            width: _playButtonSize.w,
            height: _playButtonSize.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(_playButtonRadius.r),
            ),
            clipBehavior: Clip.antiAlias,
            child: Center(
              child: SvgUtils.safeSvg(
                'assets/images/start.svg',
                _playIconWidth.w,
                _playIconHeight.h,
                fallbackIcon: Icons.play_arrow,
              ),
            ),
          )
        ],
      ),
    );
  }
}