import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../forgot_password/forgot_password_page.dart';
import '../../forgot_password/widgets/email_input_widget.dart';
import '../../sign_up/sign_up_page.dart';
import 'google_sign_in_button_widget.dart';
import '../../widgets/password_input_widget.dart';
import 'or_divider.dart';
import 'auth_prompt_row.dart';
import '../../widgets/continue_button.dart';

class SignInForm extends StatelessWidget {
  static const double _inputFieldSpacing = 10;
  static const double _afterButtonSpacing = 40;
  static const double _afterOrSpacing = 40;
  static const double _afterGoogleSpacing = 50;

  const SignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const EmailInputWidget(),
          SizedBox(height: _inputFieldSpacing.h),
          const PasswordInputWidget(),
          SizedBox(height: _inputFieldSpacing.h),
          _buildForgotPassword(context),
          SizedBox(height: 30.h),
          _buildContinueButton(),
          SizedBox(height: _afterButtonSpacing.h),
          const OrDivider(),
          SizedBox(height: _afterOrSpacing.h),
          const GoogleSignInButton(),
          SizedBox(height: _afterGoogleSpacing.h),
          AuthPromptRow(
            prefixText: AppStrings.bio2Prefix,
            buttonText: AppStrings.signUp,
            onPressed: () => _navigateToSignUp(context),
          ),
        ],
      ),
    );
  }

  Widget _buildForgotPassword(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ForgotPasswordPage()),
        ),
        child: Text(
          AppStrings.forgotPassword,
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return ContinueButton(
      hint: AppStrings.bioAction,
      onPressed: () {},
    );
  }

  void _navigateToSignUp(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignUpPage()),
    );
  }
}