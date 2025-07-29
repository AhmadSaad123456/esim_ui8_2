// regional_listview_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_colors.dart';
import '../../../utils/image_utils.dart';
import '../../../utils/svg_utils.dart';
class RegionList extends StatelessWidget {
  const RegionList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> regions = [
      {'name': 'Asia', 'image': 'assets/images/logo1.png'},
      {'name': 'Europe', 'image': 'assets/images/logo2.png'},
      {'name': 'Africa', 'image': 'assets/images/logo3.png'},
      {'name': 'North America', 'image': 'assets/images/logo4.png'},
      {'name': 'South America', 'image': 'assets/images/logo5.png'},
      {'name': 'Oceania', 'image': 'assets/images/logo6.png'},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: regions.length,
      itemBuilder: (context, index) {
        return RegionCard(
          regionName: regions[index]['name']!,
          imagePath: regions[index]['image']!,
        );
      },
    );
  }
}

class RegionCard extends StatelessWidget {
  final String regionName;
  final String imagePath;

  const RegionCard({
    super.key,
    required this.regionName,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: const Color(0xFFF8F9FD),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                ImageUtils.safeImage(
                  imagePath,
                  36.w,
                  38.h,
                  fallbackIcon: Icons.public,
                ),
                SizedBox(width: 20.w),
                Text(
                  regionName,
                  style: TextStyle(
                    fontFamily: AppFonts.afacad,
                    fontSize: 17.sp, // Added .sp
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            SvgUtils.safeSvg(
              'assets/images/down_arrow.svg',
              20.w,
              20.h,
              fallbackIcon: Icons.arrow_drop_down,
            ),
          ],
        ),
      ),
    );
  }
}