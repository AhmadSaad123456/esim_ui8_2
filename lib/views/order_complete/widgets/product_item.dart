// product_item.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/models/product_model.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/app_sizes.dart';
import 'package:esim_ui8/constants/app_text_styles.dart';
import 'package:esim_ui8/constants/app_fonts.dart';

class ProductItem extends StatelessWidget {
  final Product product;

  const ProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cardBorder, width: 1.w),
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: AppColors.esimCard,
      ),
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.cardPaddingV.h,
        horizontal: AppSizes.cardPaddingH.w,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/item_1.png',
                    width: AppSizes.headerIconSize.w,
                    height: AppSizes.headerIconSize.h,
                    fit: BoxFit.fill,
                  ),

                  SizedBox(width: AppSizes.spacing4.w),
                  AutoSizeText(
                    product.networkName,
                    maxLines: 1,
                    style: AppTextStyles.productNetworkNameStyle,
                  ),
                ],
              ),
              SizedBox(height: AppSizes.innerCardSpacing.h),
              AutoSizeText(
                product.planDetails,
                maxLines: 1,
                style: AppTextStyles.productPlanDetailsStyle,
              ),
              AutoSizeText(
                product.validity,
                maxLines: 1,
                style: AppTextStyles.productValidityStyle,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AutoSizeText(
                product.country,
                maxLines: 1,
                style: AppTextStyles.productCountryStyle,
              ),
              SizedBox(height: AppSizes.spacing38.h),
              AutoSizeText(
                product.price,
                maxLines: 1,
                style: AppTextStyles.productPriceTextStyle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}