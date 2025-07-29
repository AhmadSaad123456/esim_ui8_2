import 'package:esim_ui8/views/airmoney_membership/widgets/promotion_banner_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../airmoney_membership/widgets/app_header.dart';
import '../airmoney_membership/widgets/esim_card.dart';
import '../airmoney_membership/widgets/membership_card.dart';
import '../airmoney_membership/widgets/promotion_banner.dart';
import '../airmoney_membership/widgets/redeem_button.dart';
import '../airmoney_membership/widgets/transaction_history.dart';
import '../airmoney_membership/widgets/voucher_section.dart';
import '../../constants/app_colors.dart';

class WalletMembershipPage extends StatefulWidget {
  const WalletMembershipPage({super.key});

  @override
  State<WalletMembershipPage> createState() => _AirmoneyMembershipState();
}

class _AirmoneyMembershipState extends State<WalletMembershipPage> {
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(375, 812));

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Fixed: Pass the required callback parameter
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
                      const PromotionBanner2(),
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