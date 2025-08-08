import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../constants/app_colors.dart';
import '../../constants/dimens.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/image_utils.dart';

class ESimCard extends StatelessWidget {
  final String title;
  final String logo;
  final String countries;
  final String dataPlan;
  final String validity;
  final String price;
  final Color color;
  final bool showActionButtons;
  final VoidCallback? onDetailsPressed;
  final VoidCallback? onTopUpPressed;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  const ESimCard({
    super.key,
    required this.title,
    required this.logo,
    required this.countries,
    required this.dataPlan,
    required this.validity,
    required this.price,
    required this.color,
    this.showActionButtons = true,
    this.onDetailsPressed,
    this.onTopUpPressed,
    this.margin,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cardBorder, width: 1.w),
        borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
        color: color,
      ),
      padding: padding ?? EdgeInsets.symmetric(
        vertical: 16.h, // Using direct value since constant missing
        horizontal: 8.w, // Using direct value since constant missing
      ),
      margin: margin ?? EdgeInsets.only(bottom: 12.h), // Using direct value since constant missing
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderRow(),
          SizedBox(height: AppDimens.spacing21.h),
          _buildDetailsRow(),
          if (showActionButtons) ...[
            SizedBox(height: AppDimens.spacing20.h),
            _buildActionButtons(context),
          ],
        ],
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      children: [
        ImageUtils.safeImage(
          logo,
          AppDimens.contactIconSizeSmall.w,
          AppDimens.contactIconSizeSmall.h,
          fallbackIcon: Icons.signal_cellular_alt,
        ),
        SizedBox(width: 4.w), // Using direct value since constant missing
        Expanded(
          child: AutoSizeText(
            title,
            maxLines: 1,
            style: AppTextStyles.cardTitleStyle.copyWith(fontSize: 15.sp), // Using direct value
          ),
        ),
        AutoSizeText(
          countries,
          maxLines: 1,
          style: AppTextStyles.countryTextStyle.copyWith(fontSize: 13.sp), // Using direct value
        ),
      ],
    );
  }

  Widget _buildDetailsRow() {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AutoSizeText(
              dataPlan,
              maxLines: 1,
              style: AppTextStyles.dataPlanTextStyle.copyWith(fontSize: 15.sp), // Using direct value
            ),
            SizedBox(height: 4.h), // Using direct value
            AutoSizeText(
              validity,
              maxLines: 1,
              style: AppTextStyles.validityTextStyle.copyWith(fontSize: 13.sp), // Using direct value
            ),
          ],
        ),
        const Spacer(),
        AutoSizeText(
          price,
          maxLines: 1,
          style: AppTextStyles.priceTextStyle.copyWith(fontSize: 24.sp), // Using direct value
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: onTopUpPressed ?? () => debugPrint('Top up pressed'),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 11.h), // Using direct value
              side: const BorderSide(color: AppColors.refillButton),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
              ),
            ),
            child: AutoSizeText(
              AppStrings.topUp,
              maxLines: 1,
              style: AppTextStyles.buttonTextStyle.copyWith(fontSize: 14.sp), // Using direct value
            ),
          ),
        ),
        SizedBox(width: 17.w), // Using direct value since constant missing
        Expanded(
          child: ElevatedButton(
            onPressed: onDetailsPressed ?? () => debugPrint('Details pressed'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 11.h), // Using direct value
              backgroundColor: AppColors.refillButton,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
              ),
            ),
            child: AutoSizeText(
              AppStrings.details,
              maxLines: 1,
              style: AppTextStyles.buttonTextStyle.copyWith(
                color: AppColors.white,
                fontSize: 14.sp, // Using direct value
              ),
            ),
          ),
        ),
      ],
    );
  }
}