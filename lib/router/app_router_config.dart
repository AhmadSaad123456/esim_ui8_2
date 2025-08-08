/// File: lib/app_router/app_router_config.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:esim_ui8/models/product_model.dart';
import 'package:esim_ui8/views/sign_in/sign_in_page.dart';
import 'package:esim_ui8/views/sign_up/sign_up_page.dart';
import 'package:esim_ui8/views/forgot_password/forgot_password_page.dart';
import 'package:esim_ui8/views/reset_password/reset_password_page.dart';
import 'package:esim_ui8/views/otpverification/otpverification.dart';
import 'package:esim_ui8/views/home_screen/home_screen_page.dart';
import 'package:esim_ui8/views/secure_checkout/secure_checkout_page.dart';
import 'package:esim_ui8/views/activate_your_esim/activate_your_esim_page.dart';
import 'package:esim_ui8/views/contact_us/contact_use_page.dart';
import 'package:esim_ui8/views/details/details_page.dart';
import 'package:esim_ui8/views/languages/languages_page.dart';
import 'package:esim_ui8/views/manual_your_esim/manual_your_esim_page.dart';
import 'package:esim_ui8/views/more_info/more_info_page.dart';
import 'package:esim_ui8/views/my_sim/my_sim_page.dart';
import 'package:esim_ui8/views/airmoney_membership/airmoney_membership_page.dart';
import 'package:esim_ui8/views/order_complete/order_complete_page.dart';
import 'package:esim_ui8/views/orders_menu/orders_menu_page.dart';
import 'package:esim_ui8/views/organization/organization_page.dart';
import 'package:esim_ui8/views/package_page/package_page.dart';
import 'package:esim_ui8/views/qr_code_scan/qr_code_scan_page.dart';
import 'package:esim_ui8/views/refer_earn/refer_earn_page.dart';
import 'package:esim_ui8/views/saved_cards/saved_cards_page.dart';
import 'package:esim_ui8/views/wallet/wallet_page_1.dart';
import 'package:esim_ui8/views/wallet_main/wallet_main_page.dart' hide WalletPage;
import 'package:esim_ui8/views/wallet_membership/wallet_membership_page.dart';

import 'app_router.dart';

/// The global GoRouter configuration with fade transitions
final GoRouter router = GoRouter(
  initialLocation: AppRouter.signIn,
  debugLogDiagnostics: true,
  routes: [
    _fadeRoute(AppRouter.signIn, const SignInPage()),
    _fadeRoute(AppRouter.signUp, const SignUpPage()),
    _fadeRoute(AppRouter.forgotPassword, const ForgotPasswordPage()),
    _fadeRoute(AppRouter.resetPassword, const ResetPasswordPage()),
    _fadeRoute(AppRouter.otpVerification, const OtpVerification()),
    _fadeRoute(AppRouter.homeScreen, const HomeScreen()),
    _fadeRoute(AppRouter.securecheckout, const SecureCheckoutPage()),
    _fadeRoute(AppRouter.activateEsim, const ActivateESimPage()),
    _fadeRoute(AppRouter.contactUs, const ContactUs()),
    _fadeRoute(AppRouter.details, const CurrentEsim()),
    _fadeRoute(AppRouter.languages, const Languages()),
    _fadeRoute(AppRouter.manualEsim, const ManualYourEsimPage()),
    _fadeRoute(AppRouter.moreInfo, const MoreInfo()),
    _fadeRoute(AppRouter.mySim, const CurrentEsim()),
    _fadeRoute(AppRouter.airmoneyMembership, const AirmoneyMembershipPage()),
    GoRoute(
      path: AppRouter.orderComplete,
      pageBuilder: (context, state) {
        final product = state.extra as Product;
        return _fade(state, OrderCompletePage(product: product));
      },
    ),
    _fadeRoute(AppRouter.ordersMenu, const Order()),
    _fadeRoute(AppRouter.organization, const Organization()),
    _fadeRoute(AppRouter.package, const PackagePage()),
    _fadeRoute(AppRouter.qrCode, const QrCodeScanPage()),
    _fadeRoute(AppRouter.referEarn, const ReferEarn()),
    _fadeRoute(AppRouter.savedCards, const SaveCard()),
    GoRoute(
      path: AppRouter.wallet,
      pageBuilder: (context, state) => _fade(state, WalletPage(onNext: () {})),
    ),
    _fadeRoute(AppRouter.walletMain, const WalletMainPage()),
    _fadeRoute(AppRouter.walletMembership, const WalletMembershipPage()),
  ],
  errorPageBuilder: (context, state) => _fade(
    state,
    Scaffold(
      body: Center(child: Text('404 - Page Not Found: ${state.uri}')),
    ),
  ),
);

/// Helper to create a GoRoute with a fade transition
GoRoute _fadeRoute(String path, Widget page) {
  return GoRoute(
    path: path,
    pageBuilder: (context, state) => _fade(state, page),
  );
}

/// Creates a pure fade transition
CustomTransitionPage _fade(GoRouterState state, Widget child) {
  return CustomTransitionPage(
    key: ValueKey('${state.uri.path}-${state.extra ?? ''}'),
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
  );
}