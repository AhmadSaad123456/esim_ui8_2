// sign_up_page.dart
import 'package:esim_ui8/views/sign_up/widgets/custom_app_bar.dart';
import 'package:esim_ui8/views/sign_up/widgets/header_image.dart';
import 'package:esim_ui8/views/sign_up/widgets/input_fields_column.dart';
import 'package:esim_ui8/views/sign_up/widgets/login_prompt.dart';
import 'package:esim_ui8/views/sign_up/widgets/section_title.dart';
import 'package:esim_ui8/views/sign_up/widgets/terms_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../constants/app_strings.dart';
import '../../constants/dimens.dart'; // Updated import
import '../../router/app_router.dart';
import '../sign_in/sign_in_page.dart';
import '../widgets/continue_button.dart';

class SignUpPage extends StatelessWidget {
  static const double _extraBottomSpacing = 80;
  static const String routeName = AppRouter.signUp;

  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimens.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: AppDimens.spacing20.h),
              const HeaderImage(),
              const SectionTitle(title: AppStrings.signUp),
              SizedBox(height: AppDimens.spaceL.h),
              const InputFieldsColumn(),
              SizedBox(height: AppDimens.spaceL.h),
              const TermsText(),
              SizedBox(height: AppDimens.spaceL.h),
              _buildContinueButton(context),
              SizedBox(height: AppDimens.spacing50.h),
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
    context.pushNamed(SignInPage.routeName);
  }
}