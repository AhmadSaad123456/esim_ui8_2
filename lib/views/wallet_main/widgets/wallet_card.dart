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
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = (AppDimens.paddingLarge * 2).w;
    final gradientWidth = screenWidth - horizontalPadding - AppDimens.spacingMedium.w;
    final gradientHeight = AppDimens.walletCardHeight.h;

    return SizedBox(
      width: screenWidth - horizontalPadding,
      height: AppDimens.walletCardHeight.h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Back Layer
          Positioned(
            left: 0,
            top: AppDimens.spacingSmall.h,
            child: _buildCardLayer(
              width: screenWidth - horizontalPadding,
              height: 134.h,
              colors: const [Color(0xFFFDAA90), Color(0xFFFDAA90)],
            ),
          ),

          // Middle Layer
          Positioned(
            left: 7.w,
            top: AppDimens.spacingXSmall.h,
            child: _buildCardLayer(
              width: screenWidth - horizontalPadding - 14.w,
              height: 154.h,
              colors: const [Color(0xFF7AD0FF), Color(0xFF7AD0FF)],
            ),
          ),

          // Frontmost Layer
          Positioned(
            left: 15.w,
            top: 0,
            right: 15.w,
            child: SizedBox(
              width: gradientWidth,
              height: gradientHeight,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  _buildCardLayer(
                    width: gradientWidth,
                    height: gradientHeight,
                    borderRadius: AppDimens.cardRadiusLarge.r,
                    colors: const [
                      Color(0xFFD8ECF7),
                      Color(0xFFD6F2E4),
                      Color(0xFFE5D8F0),
                    ],
                    stops: const [0.0, 0.72, 1.0],
                  ),

                  // Left Circle
                  Positioned(
                    left: 5.w,
                    top: (gradientHeight - 97.h) / 1.5,
                    child: Transform.rotate(
                      angle: -2.44346,
                      child: Container(
                        width: 97.w,
                        height: 97.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color(0xFFFFFFFF),
                              const Color(0x00FFFFFF),
                            ],
                            stops: const [0.0, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Right Circle
                  Positioned(
                    left: 78.w,
                    top: (gradientHeight - 97.h) / 1.5,
                    child: Container(
                      width: 97.w,
                      height: 97.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFFFFFFFF),
                            const Color(0x00FFFFFF),
                          ],
                          stops: const [0.0, 1.0],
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
              padding: EdgeInsets.symmetric(
                horizontal: AppDimens.paddingLarge.w,
                vertical: AppDimens.paddingSmall.h,
              ),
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
                          fontSize: AppDimens.fontSizeExtraSmall.sp,
                          color: AppColors.textSecondary,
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
                            color: AppColors.textPrimary,
                            height: 1.3,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),

                  // Bottom Text Row
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings.userName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: AppDimens.fontSizeExtraDoubleSmall.sp,
                            color: AppColors.textPrimary,
                            height: 1.2,
                          ),
                        ),
                        Text(
                          AppStrings.expiryDate,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: AppDimens.fontSizeExtraDoubleSmall.sp,
                            color: AppColors.textPrimary,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Mastercard Logo
          Positioned(
            right: 30.w,
            top: AppDimens.paddingMedium.h,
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
            bottom: AppDimens.paddingMedium.h,
            child: Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.kBlack,
                  minimumSize: Size(132.w, 37.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimens.buttonRadius.r),
                  ),
                  padding: EdgeInsets.zero,
                ),
                onPressed: onRefillPressed ?? () {},
                child: AutoSizeText(
                  AppStrings.refillNow,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: AppDimens.fontSizeExtraSmall.sp,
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
    double borderRadius = AppDimens.cardRadius,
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