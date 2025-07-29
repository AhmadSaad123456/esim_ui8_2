import 'package:esim_ui8/views/sign_up/widgets/custom_app_bar.dart';
import 'package:esim_ui8/views/sign_up/widgets/header_image.dart';
import 'package:esim_ui8/views/sign_up/widgets/input_fields_column.dart';
import 'package:esim_ui8/views/sign_up/widgets/login_prompt.dart';
import 'package:esim_ui8/views/sign_up/widgets/section_title.dart';
import 'package:esim_ui8/views/sign_up/widgets/terms_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_strings.dart';
import '../sign_in/sign_in_page.dart';
import '../widgets/continue_button.dart';

class SignUpPage extends StatelessWidget {
  static const double _extraBottomSpacing = 80;

  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.mediumPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              const HeaderImage(),
              const SectionTitle(title: AppStrings.signUp),
              SizedBox(height: 24.h),
              const InputFieldsColumn(),
              SizedBox(height: 24.h),
              const TermsText(),
              SizedBox(height: 24.h),
              _buildContinueButton(context),
              SizedBox(height: 50.h),
              const LoginPrompt(),
              SizedBox(height: _extraBottomSpacing.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    return Center(
      child: ContinueButton(
        hint: AppStrings.continueText,
        onPressed: () => _navigateToSignIn(context),
      ),
    );
  }

  void _navigateToSignIn(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignInPage()),
    );
  }
}