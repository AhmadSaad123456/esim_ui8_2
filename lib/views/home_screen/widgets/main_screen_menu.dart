import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../airmoney_membership/airmoney_membership_page.dart';
import '../../contact_us/contact_use_page.dart';
import '../../languages/languages_page.dart';
import '../../more_info/more_info_page.dart';
import '../../orders_menu/orders_menu_page.dart';
import '../../organization/organization_page.dart';
import '../../refer_earn/refer_earn_page.dart';
import '../../saved_cards/saved_cards_page.dart';

class MainScreenMenu extends StatelessWidget {
  final VoidCallback? onProfileTap;
  final VoidCallback? onHomeTap;

  const MainScreenMenu({Key? key, this.onProfileTap, this.onHomeTap}) : super(key: key);

  Widget _safeSvg(String path, double width, double height, {Color? color}) {
    if (path.isEmpty) {
      return Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: const Icon(Icons.image, size: 12),
      );
    }

    return SvgPicture.asset(
      path,
      width: width,
      height: height,
      color: color,
      placeholderBuilder: (context) => Container(
        width: width,
        height: height,
        color: Colors.grey[200],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.primary,
      child: SingleChildScrollView(
        padding: EdgeInsets.only(top: 16.h, bottom: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: onProfileTap,
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/profile_54.png',
                          width: 48.w,
                          height: 48.h,
                        ),

                        SizedBox(width: 8.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AutoSizeText(
                              'JHON Head',
                              maxLines: 1,
                              style: TextStyle(
                                fontFamily: AppFonts.afacad,
                                fontWeight: FontWeight.w600,
                                fontSize: 21.sp,
                                color: Colors.white,
                              ),
                            ),
                            AutoSizeText(
                              '\$54.65',
                              maxLines: 1,
                              style: TextStyle(
                                fontFamily: AppFonts.afacad,
                                fontWeight: FontWeight.w400,
                                fontSize: 13.sp,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  _safeSvg('assets/images/ellipse.svg', 48.w, 48.h),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // Home menu item – full-width tappable with ripple
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onHomeTap,
                  borderRadius: BorderRadius.circular(8.r),
                  splashColor: Colors.white24,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                  ),
                ),
              ),
            ),
            // Other menu items
            ..._buildMenuItems(context),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMenuItems(BuildContext context) {
    final items = [
      _menuItemWithDivider("assets/images/I1.svg", "Account Information", onTap: () {}),
      _menuItemWithDivider("assets/images/I2.svg", "Saved Cards",onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SaveCard()));
      }),
      _menuItemWithDivider("assets/images/I3.svg", "Earn & Refer", onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReferEarn()));
      }),
      _menuItemWithDivider("assets/images/I4.svg", "Organizations", onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const Organization()));
      }),
      _menuItemWithDivider("assets/images/I5.svg", "Order", onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const Order()));
      }),
      _menuItemWithDivider("assets/images/I6.svg", "Help Center", onTap: () {}),
      _menuItemWithDivider("assets/images/I7.svg", "Languages", onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const Languages()));
      }),
      _menuItemWithDivider("assets/images/I8.svg", "USD \$", onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AirmoneyMembershipPage()));
      }),
      _menuItemWithDivider("assets/images/I9.svg", "Contact Us", onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ContactUs()));
      }),
      _menuItemWithDivider("assets/images/I10.svg", "More Details", onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MoreInfo()));
      }),
      _menuItemWithDivider("assets/images/I11.svg", "Themes", onTap: () {}),
      _menuItemWithDivider("assets/images/I12.svg", "Other", onTap: () {}),
      _menuItemWithDivider("assets/images/I13.svg", "Logout", onTap: () {}),
    ];
    return items;
  }

  Widget _menuItemWithDivider(String iconPath, String title, {VoidCallback? onTap}) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: _buildMenuItem(icon: iconPath, title: title, onTap: onTap),
        ),
        Divider(height: 40.h, thickness: 1, color: Colors.white),
      ],
    );
  }

  Widget _buildMenuItem({required String icon, required String title, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          _safeSvg(icon, 18.w, 18.h, color: Colors.white),
          SizedBox(width: 12.w),
          Expanded(
            child: AutoSizeText(
              title,
              maxLines: 1,
              style: TextStyle(
                fontFamily: AppFonts.afacad,
                color: Colors.white,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.28,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}