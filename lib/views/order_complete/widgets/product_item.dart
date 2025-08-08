import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/models/product_model.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/constants/dimens.dart';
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
        borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
        color: AppColors.esimCard,
      ),
      padding: EdgeInsets.symmetric(
        vertical: AppDimens.cardPaddingVertical.h,
        horizontal: AppDimens.cardPaddingHorizontal.w,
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
                    width: AppDimens.headerIconSize.w,
                    height: AppDimens.headerIconSize.h,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(width: AppDimens.spacing4.w),
                  AutoSizeText(
                    product.networkName,
                    maxLines: 1,
                    style: AppTextStyles.productNetworkNameStyle,
                  ),
                ],
              ),
              SizedBox(height: AppDimens.innerCardSpacing.h),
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
              SizedBox(height: AppDimens.spacing38.h),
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