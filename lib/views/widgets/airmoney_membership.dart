// lib/views/widgets/airmoney_membership.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:esim_ui8/constants/app_colors.dart';
import 'package:esim_ui8/views/widgets/app_header.dart';
import '../airmoney_membership/widgets/membership_card.dart';
import '../airmoney_membership/widgets/redeem_button.dart';
import '../airmoney_membership/widgets/transaction_history.dart';
import '../airmoney_membership/widgets/voucher_section.dart';
import 'esim_card.dart';

class AirmoneyMembership extends StatelessWidget {
  final String title;
  final VoidCallback onBackPressed;
  final VoidCallback onRedeemPressed;
  final Widget promotionBanner;
  final Widget secondaryPromotion;
  final Widget voucherSection;
  final Widget membershipCard;
  final Widget transactionHistory;
  final Widget esimCard; // Added esimCard parameter

  const AirmoneyMembership({
    super.key,
    required this.title,
    required this.onBackPressed,
    required this.onRedeemPressed,
    required this.promotionBanner,
    required this.secondaryPromotion,
    required this.voucherSection,
    required this.membershipCard,
    required this.transactionHistory,
    required this.esimCard, // Marked as required
  });

  factory AirmoneyMembership.defaultView({
    Key? key,
    required String title,
    required VoidCallback onBackPressed,
    required VoidCallback onRedeemPressed,
    required Widget promotionBanner,
    required Widget secondaryPromotion,
    required Widget esimCard, // Added esimCard parameter
  }) {
    return AirmoneyMembership(
      key: key,
      title: title,
      onBackPressed: onBackPressed,
      onRedeemPressed: onRedeemPressed,
      promotionBanner: promotionBanner,
      secondaryPromotion: secondaryPromotion,
      voucherSection: const VoucherSection(),
      membershipCard: const MembershipCard(),
      transactionHistory: const TransactionHistory(),
      esimCard: esimCard, // Pass the esimCard widget
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: title,
              onBackPressed: onBackPressed,
              padding: EdgeInsets.only(
                left: 20.w,
                top: 13.h,
                bottom: 40.h,
                right: 20.w,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  color: AppColors.backgroundLight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      promotionBanner,
                      esimCard, // Use the passed esimCard widget
                      voucherSection,
                      RedeemButton(onPressed: onRedeemPressed),
                      membershipCard,
                      secondaryPromotion,
                      transactionHistory,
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