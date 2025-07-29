import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:esim_ui8/models/product_model.dart';
import 'package:esim_ui8/views/order_complete/order_complete_page.dart';
import 'package:esim_ui8/views/secure_checkout/widgets/compatibility_check.dart';
import 'package:esim_ui8/views/secure_checkout/widgets/payment_amount.dart';
import 'package:esim_ui8/views/secure_checkout/widgets/bottom_button.dart';
import '../../constants/app_assets.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/dimens.dart';
import '../base_screen/base_screen.dart';
import '../order_complete/widgets/product_item.dart';

class SecureCheckout extends StatefulWidget {
  const SecureCheckout({super.key});

  @override
  SecureCheckoutState createState() => SecureCheckoutState();
}

class SecureCheckoutState extends State<SecureCheckout> {
  bool _isChecked = false;

  final List<Product> _products = [
    Product(
      networkLogo: AppAssets.item1,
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
      child: Container(
        color: AppColors.white,
        child: Column(
          children: [
            // Main scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: AppDimens.padding21.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _products.length,
                      separatorBuilder: (_, __) => SizedBox(height: AppDimens.space38.h),
                      itemBuilder: (_, idx) => ProductItem(product: _products[idx]),
                    ),
                    SizedBox(height: AppDimens.space30.h),
                    CompatibilityCheck(
                      isChecked: _isChecked,
                      onChanged: (v) => setState(() => _isChecked = v!),
                    ),
                    SizedBox(height: AppDimens.space30.h),
                    const PaymentAmount(),
                    // Add extra space at the bottom to account for the button
                    SizedBox(height: AppDimens.space8.h),
                  ],
                ),
              ),
            ),

            // Bottom button positioned at the bottom of the screen
            BottomButton(
              isEnabled: _isChecked,
              onPressed: _isChecked ? _navigateToOrderComplete : null,
            ),
          ],
        ),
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