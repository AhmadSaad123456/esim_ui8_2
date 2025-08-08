// lib/views/secure_checkout/secure_checkout_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:esim_ui8/models/product_model.dart';
import 'package:esim_ui8/views/secure_checkout/widgets/bottom_button.dart';
import 'package:esim_ui8/views/secure_checkout/widgets/compatibility_check.dart';
import 'package:esim_ui8/views/secure_checkout/widgets/payment_amount.dart';
import 'package:esim_ui8/views/order_complete/order_complete_page.dart';
import 'package:esim_ui8/views/order_complete/widgets/product_item.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:esim_ui8/constants/dimens.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import '../base_screen/base_screen.dart';

class SecureCheckoutPage extends StatefulWidget {
  const SecureCheckoutPage({super.key});

  @override
  SecureCheckoutPageState createState() => SecureCheckoutPageState();
}

class SecureCheckoutPageState extends State<SecureCheckoutPage> {
  bool _isChecked = false;

  final List<Product> _products = [
    Product(
      networkLogo: 'assets/item1.png',
      networkName: AppStrings.networkAirtel,
      planDetails: AppStrings.planDetails,
      validity: AppStrings.validity24Days,
      country: AppStrings.countryAmerica,
      price: AppStrings.price53,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: AppStrings.secureCheckout,
      child: Column(
        children: [
          // Scrollable product list and options
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppDimens.spacing21.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _products.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: AppDimens.spacing38.h),
                    itemBuilder: (_, idx) =>
                        ProductItem(product: _products[idx]),
                  ),
                  SizedBox(height: AppDimens.spacing30.h),
                  CompatibilityCheck(
                    isChecked: _isChecked,
                    onChanged: (v) => setState(() => _isChecked = v!),
                  ),
                  SizedBox(height: AppDimens.spacing30.h),
                  const PaymentAmount(),
                  SizedBox(height: AppDimens.spaceS.h),
                ],
              ),
            ),
          ),

          // Bottom action button
          BottomButton(
            isEnabled: _isChecked,
            onPressed: _isChecked ? _navigateToOrderComplete : null,
          ),
        ],
      ),
    );
  }

  void _navigateToOrderComplete() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OrderCompletePage(product: _products[0]),
      ),
    );
  }
}