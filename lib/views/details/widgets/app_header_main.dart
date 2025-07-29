import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_fonts.dart';
import '../../../utils/image_utils.dart';
import '../../../utils/svg_utils.dart';

class AppHeaderMain extends StatelessWidget {
  final String userName;
  final String balance;
  final VoidCallback? onProfileTap;

  const AppHeaderMain({
    Key? key,
    required this.userName,
    required this.balance,
    this.onProfileTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.marginHorizontal.w,
        vertical: 16.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Profile section with tap handler
          GestureDetector(
            onTap: onProfileTap,
            child: Row(
              children: [
                ImageUtils.safeImage(
                  'assets/images/profile_67.png',
                  48.w,
                  48.h,
                  fallbackIcon: Icons.person,
                ),
                SizedBox(width: 8.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      userName,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    AutoSizeText(
                      balance,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.primary,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                        color: AppColors.textGray,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SvgUtils.safeSvg(
            AppAssets.ellipse,
            48.w,
            48.h,
            fallbackIcon: Icons.more_vert,
          ),
        ],
      ),
    );
  }
}