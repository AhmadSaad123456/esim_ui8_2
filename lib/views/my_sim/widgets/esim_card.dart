import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';
import '../../../utils/image_utils.dart';
import '../../details/details_page.dart';


class EsimCard extends StatelessWidget {
  final String title;
  final String logo;
  final String countries;
  final String dataPlan;
  final String validity;
  final String price;
  final Color color;
  final bool isFirst;

  const EsimCard({
    super.key,
    required this.title,
    required this.logo,
    required this.countries,
    required this.dataPlan,
    required this.validity,
    required this.price,
    required this.color,
    required this.isFirst,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cardBorder, width: 1.w),
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: color,
      ),
      padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMedium.h),
      margin: EdgeInsets.only(bottom: AppSizes.spacingSmall.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderRow(),
          SizedBox(height: AppSizes.spacing21.h),
          _buildDetailsRow(),
          SizedBox(height: AppSizes.spacing20.h),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.spacingSmall22.w),
      child: Row(
        children: [
          ImageUtils.safeImage(
            logo,
            AppSizes.iconSizeMediumm.w,
            AppSizes.iconSizeMediumm.h,
            fallbackIcon: Icons.signal_cellular_alt,
          ),
          SizedBox(width: AppSizes.spacingExtraSmall.w),
          Expanded(
            child: AutoSizeText(
              title,
              maxLines: 1,
              style: AppTextStyles.cardTitleStyle.copyWith(fontSize: 15.sp),
            ),
          ),
          AutoSizeText(
            countries,
            maxLines: 1,
            style: AppTextStyles.countryTextStyle.copyWith(fontSize: 13.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.spacingSmall22.w),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoSizeText(
                dataPlan,
                maxLines: 1,
                style: AppTextStyles.dataPlanTextStyle.copyWith(fontSize: 15.sp),
              ),
              SizedBox(height: 4.h),
              AutoSizeText(
                validity,
                maxLines: 1,
                style: AppTextStyles.validityTextStyle.copyWith(fontSize: 13.sp),
              ),
            ],
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.only(right: AppSizes.spacingSmall22.w),
            child: AutoSizeText(
              price,
              maxLines: 1,
              style: AppTextStyles.priceTextStyle.copyWith(fontSize: 24.sp),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.spacingSmall22.w),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => print('Top up pressed'),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: AppSizes.buttonVerticalPadding.h),
                side: const BorderSide(color: AppColors.refillButton),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius22.r),
                ),
              ),
              child: AutoSizeText(
                AppStrings.topUp,
                maxLines: 1,
                style: AppTextStyles.buttonTextStyle.copyWith(fontSize: 14.sp),
              ),
            ),
          ),
          SizedBox(width: AppSizes.spacing17.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () => _handleDetailsPress(context),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: AppSizes.buttonVerticalPadding.h),
                backgroundColor: AppColors.refillButton,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius22.r),
                ),
              ),
              child: AutoSizeText(
                AppStrings.details,
                maxLines: 1,
                style: AppTextStyles.buttonTextStyle.copyWith(
                  color: AppColors.white,
                  fontSize: 14.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleDetailsPress(BuildContext context) {
    if (isFirst) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const EsimDetails()));
    } else {
      print('Details pressed for $title');
    }
  }
}