// custom_bottom_navbar.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppSizes.bottomNavBarBorderRadius.r),
          topRight: Radius.circular(AppSizes.bottomNavBarBorderRadius.r),
        ),
        color: Colors.white,
      ),
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.bottomNavBarVerticalPadding.h,
      ),
      height: AppSizes.bottomNavBarHeight.h,
      child: Row(
        children: [
          _buildExpandedNavItem(0, AppStrings.homeTab, AppAssets.homeIcon),
          _buildExpandedNavItem(1, AppStrings.myESimTab, AppAssets.movieIcon),
          _buildExpandedNavItem(2, AppStrings.packageTab, AppAssets.countryIcon),
          _buildExpandedNavItem(3, AppStrings.walletTab, AppAssets.walletIcon),
        ],
      ),
    );
  }

  Widget _buildExpandedNavItem(int index, String label, String icon) {
    return Expanded(
      child: _buildNavItem(index, label, icon),
    );
  }

  Widget _buildNavItem(int index, String label, String icon) {
    final bool active = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              icon,
              width: AppSizes.bottomNavIconSize.w,
              height: AppSizes.bottomNavIconSize.h,
              color: active ? AppColors.bottomNavActive : AppColors.bottomNavInactive,
              placeholderBuilder: (context) => const SizedBox.shrink(),
            ),
            SizedBox(height: AppSizes.bottomNavLabelSpacing.h),
            AutoSizeText(
              label,
              maxLines: 1,
              minFontSize: 5,
              style: TextStyle(
                fontSize: AppSizes.bottomNavLabelFontSize.sp,
                fontWeight: FontWeight.w500,
                color: active ? AppColors.bottomNavActive : AppColors.bottomNavInactive,
                fontFamily: 'Afacad',
              ),
            ),
          ],
        ),
      ),
    );
  }
}