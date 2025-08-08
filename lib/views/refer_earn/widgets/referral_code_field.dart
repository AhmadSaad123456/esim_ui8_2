import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/dimens.dart';

class ReferralCodeField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onCopyPressed;

  const ReferralCodeField({
    super.key,
    required this.controller,
    required this.onCopyPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor, width: 1),
        borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius),
        color: AppColors.white,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppDimens.paddingMedium,
        vertical: AppDimens.paddingSmall,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.yourReferralCode,
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: AppColors.subTextColor,
                    fontSize: AppDimens.fontSizeSmall.sp,
                  ),
                ),
                SizedBox(height: AppDimens.spacingXSmall),
                TextField(
                  controller: controller,
                  readOnly: true,
                  style: TextStyle(
                    fontFamily: 'Afacad',
                    color: AppColors.textColor,
                    fontSize: AppDimens.fontSizeExtraSmall.sp,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onCopyPressed,
            icon: SvgPicture.asset(
              AppAssets.copy,
              width: AppDimens.contactIconSizeSmall,
              height: AppDimens.contactIconSizeSmall,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}