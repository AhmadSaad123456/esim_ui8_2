// widgets/email_input.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_sizes.dart';
class EmailInput extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final TextStyle hintStyle;
  final TextStyle inputStyle;
  final double bottomMargin;

  const EmailInput({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.hintStyle,
    required this.inputStyle,
    required this.bottomMargin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: AppColors.esimCardBackground,
      ),
      padding: EdgeInsets.all(AppSizes.spacingSmall22.w),
      margin: EdgeInsets.only(bottom: bottomMargin),
      child: Row(
        children: [
          Container(
            width: AppSizes.headerIconSize.w,
            height: AppSizes.headerIconSize.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.countryFlagSize.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(0.r),
              child: SvgPicture.asset(
                AppAssets.message2,
                width: AppSizes.iconSizeMedium.w,
                height: AppSizes.iconSizeMedium.h,
              ),
            ),
          ),
          SizedBox(width: AppSizes.spacing18.w),
          Expanded(
            child: TextFormField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: hintStyle,
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: inputStyle,
              keyboardType: TextInputType.emailAddress,
            ),
          ),
        ],
      ),
    );
  }
}