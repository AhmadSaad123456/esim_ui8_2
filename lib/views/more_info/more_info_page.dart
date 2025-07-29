import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Constants imports
import '../../constants/app_colors.dart';
import '../../constants/app_assets.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/app_sizes.dart';
import '../../constants/dimens.dart';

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
              SizedBox(height: AppSizes.spacing16.h),
              Padding(
                padding: EdgeInsets.only(
                  left: AppSizes.paddingHeaderHorizontal.w,
                  top: AppSizes.spacing13.h,
                  bottom: AppSizes.spacing40.h,
                  right: AppSizes.paddingHeaderHorizontal.w,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Icon(
                        Icons.arrow_back,
                        size: AppSizes.iconSizeMedium.w,
                        color: AppColors.textDark,
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          AppStrings.moreInfoTitle,
                          style: AppTextStyles.titleStyle.copyWith(
                            fontSize: AppSizes.fontSizeXLarge.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: AppSizes.iconSizeMedium.w),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSizes.mediumPadding.w),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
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
            vertical: AppSizes.mediumPadding.h,
            horizontal: AppSizes.spacing15.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    iconAsset,
                    width: AppSizes.iconSizeMedium.w,
                    height: AppSizes.iconSizeMedium.h,
                  ),
                  SizedBox(width: AppSizes.spacing17.w),
                  Text(
                    title,
                    style: AppTextStyles.sectionTitle.copyWith(
                      fontSize: AppSizes.fontSizeSmall.sp,
                    ),
                  ),
                ],
              ),
              SvgPicture.asset(
                AppAssets.arrowLeft,
                width: AppSizes.iconSizeMedium.w,
                height: AppSizes.iconSizeMedium.h,
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(
            height: AppSizes.spacingExtraSmall.h,
            thickness: AppSizes.spacingExtraSmall.h,
            color: AppColors.cardBorder,
          ),
      ],
    );
  }
}