// lib/app_routes.dart
import 'package:flutter/material.dart';
import 'package:esim_ui8/app_transitions/app_transitions.dart';
import 'package:esim_ui8/models/product_model.dart';

import 'package:esim_ui8/views/activate_your_esim/activate_your_esim_page.dart';
import 'package:esim_ui8/views/airmoney_membership/airmoney_membership_page.dart';
import 'package:esim_ui8/views/contact_us/contact_use_page.dart';
import 'package:esim_ui8/views/details/details_page.dart';
import 'package:esim_ui8/views/forgot_password/forgot_password_page.dart';
import 'package:esim_ui8/views/home_screen/home_screen_page.dart';
import 'package:esim_ui8/views/languages/languages_page.dart';
import 'package:esim_ui8/views/manual_your_esim/manual_your_esim_page.dart';
import 'package:esim_ui8/views/more_info/more_info_page.dart';
import 'package:esim_ui8/views/my_sim/my_sim_page.dart';
import 'package:esim_ui8/views/order_complete/order_complete_page.dart';
import 'package:esim_ui8/views/organization/organization_page.dart';
import 'package:esim_ui8/views/otpverification/otpverification.dart';
import 'package:esim_ui8/views/package_page/package_page.dart';
import 'package:esim_ui8/views/qr_code_scan/qr_code_scan_page.dart';
import 'package:esim_ui8/views/refer_earn/refer_earn_page.dart';
import 'package:esim_ui8/views/reset_password/reset_password_page.dart';
import 'package:esim_ui8/views/saved_cards/saved_cards_page.dart';
import 'package:esim_ui8/views/secure_checkout/secure_checkout_page.dart';
import 'package:esim_ui8/views/sign_in/sign_in_page.dart';
import 'package:esim_ui8/views/sign_up/sign_up_page.dart';
import 'package:esim_ui8/views/wallet/wallet_page_1.dart';
import 'package:esim_ui8/views/wallet_main/wallet_main_page.dart' hide WalletPage;
import 'package:esim_ui8/views/wallet_membership/wallet_membership_page.dart';

import '../views/orders_menu/orders_menu_page.dart';

/// Centralized route definitions
final Map<String, WidgetBuilder> appRoutes = {
  '/signup':            (ctx) => const SignUpPage(),
  '/signin':            (ctx) => const SignInPage(),
  '/forgotpassword':    (ctx) => const ForgotPasswordPage(),
  '/resetpassword':     (ctx) => const ResetPasswordPage(),
  '/otpverification':   (ctx) => const OtpVerification(),
  '/homescreen':        (ctx) => const HomeScreen(),
  '/securecheckout':    (ctx) => const SecureCheckoutPage(),
  '/activateyouresim':  (ctx) => const ActivateESimPage(),
  '/contactus':         (ctx) => const ContactUs(),
  '/details':           (ctx) => const CurrentEsim(),
  '/languages':         (ctx) => const Languages(),
  '/manualyouresim':    (ctx) => const ManualYourEsimPage(),
  '/moreinfo':          (ctx) => const MoreInfo(),
  '/mysim':             (ctx) => const CurrentEsim(),
  '/airmoneymembership':(ctx) => const AirmoneyMembershipPage(),
  '/ordercomplete':     (ctx) {
    final product = ModalRoute.of(ctx)!.settings.arguments as Product;
    return OrderCompletePage(product: product);
  },
  '/ordersmenu':        (ctx) => const Order(),
  '/organization':      (ctx) => const Organization(),
  '/package':           (ctx) => const PackagePage(),
  '/qrcode':            (ctx) => const QrCodeScanPage(),
  '/referearn':         (ctx) => const ReferEarn(),
  '/savedcards':        (ctx) => const SaveCard(),
  '/wallet':            (ctx) => WalletPage(onNext: () {}),
  '/walletmain':        (ctx) => const WalletMainPage(),
  '/walletmembership':  (ctx) => const WalletMembershipPage(),
};

/// Route generator with fade transition
Route generateRoute(RouteSettings settings) {
  final builder = appRoutes[settings.name];
  if (builder != null) {
    return AppTransitions.fadeRoute(
      Builder(builder: (ctx) => builder(ctx)),
    );
  }

  return AppTransitions.fadeRoute(
    Builder(
      builder: (ctx) => Scaffold(
        body: Center(child: Text('Route for ${settings.name} not found')),
      ),
    ),
  );
}