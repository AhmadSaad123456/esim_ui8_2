import 'package:esim_ui8/views/forgot_password/forgot_password_page.dart';
import 'package:esim_ui8/views/home_screen/home_screen_page.dart';
import 'package:esim_ui8/views/my_sim/my_sim_page.dart';
import 'package:esim_ui8/views/otpverification/otpverification.dart';
import 'package:esim_ui8/views/reset_password/reset_password_page.dart';
import 'package:esim_ui8/views/secure_checkout/secure_checkout_page.dart';
import 'package:esim_ui8/views/sign_in/sign_in_page.dart';
import 'package:flutter/material.dart';

// Import only existing pages
import '../views/sign_up/sign_up_page.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/signup': (context) => const SignUpPage(),
  '/signin': (context) => const SignInPage(),
  '/forgotpassword': (context) => const ForgotPasswordPage(),
  '/resetpassword': (context) => const ResetPasswordPage(),
  '/otpverification': (context) => const OtpVerification(),
  '/homescreen': (context) => const HomeScreen(),
  '/securecheckout': (context) => const SecureCheckout(),
};