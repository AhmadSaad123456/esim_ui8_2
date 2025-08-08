import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../models/product_model.dart';
import '../base_screen/base_screen.dart';
import '../../constants/app_colors.dart';
import '../../constants/dimens.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  OrderState createState() => OrderState();
}

class OrderState extends State<Order> {
  final List<Product> products = [
    Product(
      networkLogo: "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/seL0vKhosJ/p5jc87m1_expires_30_days.png",
      networkName: AppStrings.networkAirtel,
      planDetails: AppStrings.plan3GB60min,
      validity: AppStrings.validity24Days,
      country: AppStrings.countryAmerica,
      price: AppStrings.price53_3,
    ),
  ];

  Widget _buildProductCard(Product product) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius.r),
        color: AppColors.esimCard,
        border: Border.all(color: AppColors.cardBorder, width: 1.w),
      ),
      padding: EdgeInsets.symmetric(vertical: AppDimens.spacing30.h),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimens.spacing16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppStrings.packageName, style: AppTextStyles.productPlanDetailsStyle),
                Row(
                  children: [
                    Image.network(
                      product.networkLogo,
                      width: AppDimens.iconSizeMedium.w,
                      height: AppDimens.iconSizeMedium.h,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(width: AppDimens.spacing4.w),
                    Text(
                      product.networkName,
                      style: AppTextStyles.productNetworkNameStyle,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: AppDimens.spacing27.h),
            _buildAlignedRow(AppStrings.data, product.planDetails),
            SizedBox(height: AppDimens.spacing30.h),
            _buildAlignedRow(AppStrings.day, product.validity),
            SizedBox(height: AppDimens.spacing29.h),
            _buildAlignedRow(AppStrings.states, product.country),
            SizedBox(height: AppDimens.spacing34.h),
            _buildAlignedRow(AppStrings.price, product.price),
          ],
        ),
      ),
    );
  }

  Widget _buildAlignedRow(String label, String value) {
    return Row(
      children: [
        SizedBox(
          width: 80.w,
          child: Text(label, style: AppTextStyles.productPlanDetailsStyle),
        ),
        const Spacer(),
        SizedBox(
          width: 100.w,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(value, style: AppTextStyles.productPlanDetailsStyle),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: AppStrings.orders,
      toolbarPadding: EdgeInsets.only(
        left: AppDimens.paddingHeaderHorizontal.w,
        top: AppDimens.spacing13.h,
        bottom: AppDimens.spacing40.h,
        right: AppDimens.paddingHeaderHorizontal.w,
      ),
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimens.marginHorizontal.w,
          vertical: 10.h,
        ),
        itemCount: products.length,
        separatorBuilder: (_, __) => SizedBox(height: AppDimens.spacing20.h),
        itemBuilder: (context, index) => _buildProductCard(products[index]),
      ),
    );
  }
}