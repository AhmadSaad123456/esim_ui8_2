// contact_use_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../base_screen/base_screen.dart';
import '../../constants/app_assets.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_strings.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  ContactUsState createState() => ContactUsState();
}

class ContactUsState extends State<ContactUs> {
  Widget _buildTitleSection() {
    return Padding(
      padding: EdgeInsets.only(left: AppSizes.contactTitleLeftPadding.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            AppStrings.contactQuestion,
            style: _boldTextStyle(AppSizes.fontSizeLarge.sp, color: AppColors.textPrimary),
            maxLines: 1,
            minFontSize: AppSizes.fontSizeSmall.sp.roundToDouble(),
            stepGranularity: 1,
          ),
          SizedBox(height: AppSizes.smallPadding.h),
          SizedBox(
            width: 293.w,
            child: AutoSizeText(
              AppStrings.contactSubtitle,
              style: TextStyle(
                color: AppColors.textGray,
                fontSize: AppSizes.fontSizeSmall.sp,
                fontFamily: 'Afacad',
              ),
              maxLines: 2,
              minFontSize: (AppSizes.fontSizeSmall - 2).sp.roundToDouble(),
              stepGranularity: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactOption({
    required Widget icon,
    Widget? trailing,
    required String text,
    required double bottomMargin,
  }) {
    trailing ??= Icon(
      Icons.arrow_forward_ios,
      size: AppSizes.contactTrailingIconSize.w,
      color: AppColors.textGray,
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: AppColors.backgroundLight,
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 26,
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.contactCardVerticalPadding.h,
        horizontal: AppSizes.contactCardHorizontalPadding.w,
      ),
      margin: EdgeInsets.only(
        bottom: bottomMargin,
        left: AppSizes.contactCardMarginHorizontal.w,
        right: AppSizes.contactCardMarginHorizontal.w,
      ),
      child: Row(
        children: [
          icon,
          SizedBox(width: AppSizes.contactIconTextGap.w),
          Expanded(
            child: AutoSizeText(
              text,
              style: _boldTextStyle(AppSizes.fontSizeLarge.sp, color: AppColors.textGray),
              maxLines: 1,
              minFontSize: AppSizes.fontSizeSmall.sp.roundToDouble(),
              stepGranularity: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  TextStyle _boldTextStyle(double fontSize, {required Color color}) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      fontFamily: 'Afacad',
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: AppStrings.contactUsTitle,
      backgroundColor: AppColors.backgroundLight,
      toolbarPadding: EdgeInsets.only(
        left: AppSizes.contactHeaderLeftPadding.w,
        top: AppSizes.headerTopPadding.h,
        bottom: AppSizes.contactHeaderBottomPadding.h,
        right: AppSizes.contactHeaderRightPadding.w,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSizes.smallPadding.h),
          _buildTitleSection(),
          SizedBox(height: AppSizes.spacingXLarge.h),
          _buildContactOption(
            icon: SvgPicture.asset(
              AppAssets.message2,
              width: AppSizes.contactIconSizeSmall.w,
              height: AppSizes.contactIconSizeSmall.h,
            ),
            text: AppStrings.openLiveChat,
            bottomMargin: AppSizes.spacingMediumSmall.h,
          ),
          _buildContactOption(
            icon: SvgPicture.asset(
              AppAssets.whatsapp,
              width: AppSizes.contactIconSizeMedium.w,
              height: AppSizes.contactIconSizeMedium.h,
            ),
            text: AppStrings.openWhatsapp,
            bottomMargin: AppSizes.spacingMediumSmall.h,
          ),
        ],
      ),
    );
  }
}