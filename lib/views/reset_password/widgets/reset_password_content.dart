import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_strings.dart';
import '../../widgets/continue_button.dart';
import '../../otpverification/otpverification.dart'; // تأكد إن هذا الكلاس موجود
import '../../widgets/password_input_widget.dart';

class ResetPasswordContent extends StatelessWidget {
  static const double _afterTitleSpacing = 32;
  static const double _afterPasswordSpacing = 16;
  static const double _afterInputsSpacing = 32;
  static const double _bottomSpacing = 24;
  static const double _horizontalPadding = 15;

  const ResetPasswordContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: _horizontalPadding.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(),
          SizedBox(height: _afterTitleSpacing.h),
          _buildPasswordInputs(),
          SizedBox(height: _afterInputsSpacing.h),
          _buildSubmitButton(context),
          SizedBox(height: _bottomSpacing.h),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return AutoSizeText(
      AppStrings.bio3Action,
      textAlign: TextAlign.start,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black,
        fontSize: 32.sp,
        fontFamily: 'Afacad',
      ),
      maxLines: 1,
    );
  }

  Widget _buildPasswordInputs() {
    return Column(
      children: [
        PasswordInputWidget(
          hintText: AppStrings.newPasswordHint,
          onChanged: (_) {},
        ),
        SizedBox(height: _afterPasswordSpacing.h),
        PasswordInputWidget(
          hintText: AppStrings.confirmPasswordHint,
          onChanged: (_) {},
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ContinueButton(
        hint: AppStrings.submitButton,
        onPressed: () => _navigateToOtpVerification(context),
      ),
    );
  }

  void _navigateToOtpVerification(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OtpVerification()),
    );
  }
}
