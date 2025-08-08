import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/models/product_model.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/dimens.dart';
import 'package:esim_ui8/constants/app_text_styles.dart';
import 'widgets/product_item.dart';
import '../base_screen/base_screen.dart'; // adjust path if needed

class OrderCompletePage extends StatefulWidget {
  final Product product;

  const OrderCompletePage({super.key, required this.product});

  @override
  OrderCompletePageState createState() => OrderCompletePageState();
}

class OrderCompletePageState extends State<OrderCompletePage> {
  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: AppStrings.orderCompletedTitle,
      backgroundColor: AppColors.scaffoldBackground,
      safeAreaTop: true,
      safeAreaBottom: true,
      showBackButton: true,
      // If your BaseScreen accepts a trailing widget, you can pass it here. Omitted for now.
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimens.marginHorizontal.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppDimens.spacing16.h),
            // Messages
            AutoSizeText(
              AppStrings.thankYouMessage,
              maxLines: 1,
              style: AppTextStyles.boldLargeDark,
            ),
            SizedBox(height: AppDimens.spacing11.h),
            AutoSizeText(
              AppStrings.confirmationMessage,
              maxLines: 2,
              style: AppTextStyles.bodyTextStyle,
            ),
            SizedBox(height: AppDimens.spacing15.h),
            AutoSizeText(
              AppStrings.orderIdText,
              maxLines: 1,
              style: AppTextStyles.boldLargeGray,
            ),
            SizedBox(height: AppDimens.spacing30.h),
            // Product summary
            ProductItem(product: widget.product),
            const Spacer(),
            // Action button
            Padding(
              padding: EdgeInsets.only(bottom: AppDimens.spacing20.h),
              child: ElevatedButton(
                onPressed: () {
                  // replace with your navigation or logic
                  print(AppStrings.viewESimDetailsPressed);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(vertical: AppDimens.buttonVerticalPadding.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
                  ),
                  minimumSize: Size(double.infinity, AppDimens.buttonHeight.h),
                ),
                child: AutoSizeText(
                  AppStrings.viewESimDetails,
                  maxLines: 1,
                  style: AppTextStyles.buttonLargeStyle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
