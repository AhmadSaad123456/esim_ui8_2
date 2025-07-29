// orders_menu_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../models/product_model.dart';
import '../base_screen/base_screen.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/app_fonts.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  OrderState createState() => OrderState();
}

class OrderState extends State<Order> {
  final List<Product> products = [
    Product(
      networkLogo: "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/seL0vKhosJ/p5jc87m1_expires_30_days.png",
      networkName: "Airtel",
      planDetails: "3GB/60min",
      validity: "24 Days",
      country: "America",
      price: "\$53.3",
    ),
  ];

  Widget _buildProductCard(Product product) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: AppColors.esimCard,
        border: Border.all(color: AppColors.cardBorder, width: 1.w),
      ),
      padding: EdgeInsets.symmetric(vertical: AppSizes.spacing30.h),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.spacing16.w),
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
                      width: AppSizes.iconSizeMedium.w,
                      height: AppSizes.iconSizeMedium.h,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(width: AppSizes.spacing4.w),
                    Text(
                      product.networkName,
                      style: AppTextStyles.productNetworkNameStyle,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: AppSizes.spacing27.h),
            _buildAlignedRow(AppStrings.data, product.planDetails),
            SizedBox(height: AppSizes.spacing30.h),
            _buildAlignedRow(AppStrings.day, product.validity),
            SizedBox(height: AppSizes.spacing29.h),
            _buildAlignedRow(AppStrings.states, product.country),
            SizedBox(height: AppSizes.spacing34.h),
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
        left: AppSizes.paddingHeaderHorizontal.w,
        top: AppSizes.spacing13.h,
        bottom: AppSizes.spacing40.h,
        right: AppSizes.paddingHeaderHorizontal.w,
      ),
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.marginHorizontal.w,
          vertical: 10.h, // Using numeric value temporarily
        ),
        itemCount: products.length,
        separatorBuilder: (_, __) => SizedBox(height: AppSizes.spacing20.h),
        itemBuilder: (context, index) => _buildProductCard(products[index]),
      ),
    );
  }
}