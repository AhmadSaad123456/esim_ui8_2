// airmoney_membership_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'widgets/app_header.dart';
import 'widgets/esim_card.dart';
import 'widgets/membership_card.dart';
import 'widgets/promotion_banner.dart';
import 'widgets/promotion_banner_2.dart';
import 'widgets/redeem_button.dart';
import 'widgets/transaction_history.dart';
import 'widgets/voucher_section.dart';
import '../../constants/app_colors.dart';

class AirmoneyMembership extends StatefulWidget {
  const AirmoneyMembership({super.key});

  @override
  State<AirmoneyMembership> createState() => _AirmoneyMembershipState();
}

class _AirmoneyMembershipState extends State<AirmoneyMembership> {
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(375, 812));

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              onBackPressed: () => Navigator.of(context).pop(),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  color: AppColors.backgroundLight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const PromotionBanner(),
                      const ESimCard(),
                      const VoucherSection(),
                      RedeemButton(
                        onPressed: () => debugPrint('Redeem pressed'),
                      ),
                      const MembershipCard(),
                      const TransactionHistory(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}