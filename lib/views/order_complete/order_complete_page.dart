// order_complete_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/models/product_model.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/app_sizes.dart';
import 'package:esim_ui8/constants/app_text_styles.dart';
import 'widgets/product_item.dart';

class OrderCompletePage extends StatefulWidget {
  final Product product;

  const OrderCompletePage({super.key, required this.product});

  @override
  OrderCompletePageState createState() => OrderCompletePageState();
}

class OrderCompletePageState extends State<OrderCompletePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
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
                        size: AppSizes.headerIconSize.w,
                        color: AppColors.textDark,
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: AutoSizeText(
                          AppStrings.orderCompletedTitle,
                          maxLines: 1,
                          style: AppTextStyles.headerTitleStyle,
                        ),
                      ),
                    ),
                    SizedBox(width: AppSizes.headerIconSize.w),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.marginHorizontal.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AutoSizeText(
                            AppStrings.thankYouMessage,
                            maxLines: 1,
                            style: AppTextStyles.boldLargeDark,
                          ),
                          SizedBox(height: AppSizes.spacing11.h),
                          AutoSizeText(
                            AppStrings.confirmationMessage,
                            maxLines: 2,
                            style: AppTextStyles.bodyTextStyle,
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.spacing15.h),
                      AutoSizeText(
                        AppStrings.orderIdText,
                        maxLines: 1,
                        style: AppTextStyles.boldLargeGray,
                      ),
                      SizedBox(height: AppSizes.spacing30.h),
                      ProductItem(product: widget.product),
                      const Spacer(),
                      Padding(
                        padding: EdgeInsets.only(bottom: AppSizes.spacing20.h),
                        child: ElevatedButton(
                          onPressed: () {
                            print(AppStrings.viewESimDetailsPressed);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            padding: EdgeInsets.symmetric(vertical: AppSizes.buttonVerticalPadding.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
                            ),
                            minimumSize: Size(double.infinity, AppSizes.buttonHeight.h),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}