// forgot_password_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/app_assets.dart' show AppAssets;
import '../../constants/app_colors.dart';
import '../../constants/dimens.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../reset_password/reset_password_page.dart';
import '../widgets/continue_button.dart';
import 'widgets/email_input_widget.dart';
import 'widgets/header_image.dart';
import 'widgets/title_section.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: AppDimens.forgotPasswordInputHorizontalPadding.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: AppDimens.forgotPasswordTopSpacing.h),
              _buildHeaderImage(),
              SizedBox(height: AppDimens.forgotPasswordAfterImageSpacing.h),
              _buildTitleSection(),
              SizedBox(height: AppDimens.forgotPasswordAfterTitleSpacing.h),
              _buildInputSection(context),
            ],
          ),
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
    );
  }

  Widget _buildHeaderImage() {
    return HeaderImage(
      backgroundImage: AppAssets.background2,
      foregroundImage: AppAssets.modal,
      backgroundWidth: AppDimens.backgroundWidth2,
      backgroundHeight: AppDimens.backgroundHeight2,
      foregroundWidth: AppDimens.womanWidth2,
      foregroundHeight: AppDimens.womanHeight2,
    );
  }

  Widget _buildTitleSection() {
    return TitleSection(
      title: AppStrings.passwordBio,
      subtitle: AppStrings.homeTitle,
      titleStyle: AppTextStyles.titleStyle,
      subtitleStyle: AppTextStyles.subtitleStyle,
      horizontalPadding: AppDimens.forgotPasswordInputHorizontalPadding.w,
    );
  }

  Widget _buildInputSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: AppDimens.forgotPasswordInputHorizontalPadding.w),
      child: Column(
        children: [
          const EmailInputWidget(
            hintText: AppStrings.emailOrMobileHint,
          ),
          SizedBox(height: AppDimens.forgotPasswordAfterInputSpacing.h),
          _buildSubmitButton(context),
        ],
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return ContinueButton(
      hint: AppStrings.submit,
      onPressed: () => _navigateToResetPassword(context),
    );
  }

  void _navigateToResetPassword(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ResetPasswordPage()),
    );
  }
}
