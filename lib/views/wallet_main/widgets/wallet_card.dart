import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class WalletCard extends StatelessWidget {
  final VoidCallback? onRefillPressed;

  const WalletCard({super.key, this.onRefillPressed});

  @override
  Widget build(BuildContext context) {
    final screenWidth = ScreenUtil().screenWidth;
    final hp = 22.r * 2;

    final gradientWidth = screenWidth - hp - 30;
    final gradientHeight = AppDimens.walletCardHeight;

    const circleBase = 97.0;
    final circleSize = circleBase.r;

    return SizedBox(
      width: screenWidth - hp,
      height: AppDimens.walletCardHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Back Layer
          Positioned(
            left: 0,
            top: AppDimens.cardLayer1Top,
            child: _buildCardLayer(
              width: screenWidth - hp,
              height: 134,
              colors: const [Color(0xFFFDAA90), Color(0xFFFDAA90)],
            ),
          ),

          // Middle Layer
          Positioned(
            left: 7,
            top: AppDimens.cardLayer2Top,
            child: _buildCardLayer(
              width: screenWidth - hp - 14,
              height: 154,
              colors: const [Color(0xFF7AD0FF), Color(0xFF7AD0FF)],
            ),
          ),

          // Frontmost Layer
          Positioned(
            left: 15,
            top: AppDimens.cardLayer3Top,
            child: SizedBox(
              width: gradientWidth,
              height: gradientHeight,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  _buildCardLayer(
                    width: gradientWidth,
                    height: gradientHeight,
                    borderRadius: AppDimens.walletCardBorderRadius,
                    colors: const [
                      Color(0xFFD8ECF7),
                      Color(0xFFD6F2E4),
                      Color(0xFFE5D8F0),
                    ],
                    stops: const [0.0, 0.72, 1.0],
                  ),

                  // Left Circle
                  Positioned(
                    left: 5,
                    top: (gradientHeight - circleSize) / 1.5,
                    child: Transform.rotate(
                      angle: -2.44346,
                      child: Container(
                        width: circleSize,
                        height: circleSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFFFFFFFF), Color(0x00FFFFFF)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Right Circle
                  Positioned(
                    left: 78,
                    top: (gradientHeight - circleSize) / 1.5,
                    child: Container(
                      width: circleSize,
                      height: circleSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFFFFFFFF), Color(0x00FFFFFF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Card Content
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AutoSizeText(
                        AppStrings.walletAddress,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.secondaryText,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: AutoSizeText(
                          AppStrings.walletBalance,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 53.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryText,
                            height: 1.2,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),

                  // Bottom Text Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.userName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.primaryText,
                          height: 1.2,
                        ),
                      ),
                      Text(
                        AppStrings.expiryDate,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.primaryText,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Mastercard Logo
          Positioned(
            right: 30.w,
            top: 18.h,
            child: SvgPicture.asset(
              'assets/images/mastercard.svg',
              width: 38.w,
              height: 23.h,
              fit: BoxFit.contain,
            ),
          ),

          // Refill Button
          Positioned(
            left: 0,
            right: 0,
            bottom: 20.h,
            child: Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.refillButton,
                  minimumSize: Size(132.w, 37.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(47.r),
                  ),
                  padding: EdgeInsets.zero,
                ),
                onPressed: onRefillPressed ?? () {},
                child: AutoSizeText(
                  AppStrings.refillNow,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardLayer({
    required double width,
    required double height,
    double borderRadius = 14,
    required List<Color> colors,
    List<double>? stops,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(colors: colors, stops: stops),
      ),
    );
  }
}