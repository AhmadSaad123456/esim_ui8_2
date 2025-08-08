import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Constants imports
import '../../constants/app_colors.dart';
import '../../constants/app_assets.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/dimens.dart'; // Updated import

class MoreInfo extends StatefulWidget {
  const MoreInfo({super.key});

  @override
  MoreInfoState createState() => MoreInfoState();
}

class MoreInfoState extends State<MoreInfo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: AppColors.scaffoldBackground,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: AppDimens.spacing16.h),
              Padding(
                padding: EdgeInsets.only(
                  left: AppDimens.paddingHeaderHorizontal.w,
                  top: AppDimens.spacing13.h,
                  bottom: AppDimens.spacing40.h,
                  right: AppDimens.paddingHeaderHorizontal.w,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Icon(
                        Icons.arrow_back,
                        size: AppDimens.iconSizeMedium.w,
                        color: AppColors.textDark,
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          AppStrings.moreInfoTitle,
                          style: AppTextStyles.titleStyle.copyWith(
                            fontSize: AppDimens.fontSizeXLarge.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: AppDimens.iconSizeMedium.w),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppDimens.spacing16.w),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
                        color: AppColors.esimCardBackground,
                      ),
                      child: Column(
                        children: [
                          _buildListItem(
                            iconAsset: AppAssets.info1,
                            title: AppStrings.aboutESim,
                            showDivider: true,
                          ),
                          _buildListItem(
                            iconAsset: AppAssets.info2,
                            title: AppStrings.privacyPolicy,
                            showDivider: true,
                          ),
                          _buildListItem(
                            iconAsset: AppAssets.info3,
                            title: AppStrings.termsCondition,
                            showDivider: false,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListItem({
    required String iconAsset,
    required String title,
    required bool showDivider,
  }) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: AppDimens.spacing16.h,
            horizontal: AppDimens.spacing15.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    iconAsset,
                    width: AppDimens.iconSizeMedium.w,
                    height: AppDimens.iconSizeMedium.h,
                  ),
                  SizedBox(width: AppDimens.spacing18.w),
                  Text(
                    title,
                    style: AppTextStyles.sectionTitle.copyWith(
                      fontSize: AppDimens.fontSizeSmall.sp,
                    ),
                  ),
                ],
              ),
              SvgPicture.asset(
                AppAssets.arrowLeft,
                width: AppDimens.iconSizeMedium.w,
                height: AppDimens.iconSizeMedium.h,
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(
            height: AppDimens.spaceXXS.h,
            thickness: AppDimens.spaceXXS.h,
            color: AppColors.cardBorder,
          ),
      ],
    );
  }
}