
import 'package:esim_ui8/views/sign_in/widgets/auth_header_image.dart';
import 'package:esim_ui8/views/sign_in/widgets/auth_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_strings.dart';
import '../../constants/dimens.dart'; // Updated import
import '../../constants/app_colors.dart'; // Updated import
import '../../router/app_router.dart';
import 'widgets/sign_in_form.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});
  static const String routeName = AppRouter.signIn;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: AppColors.textPrimary), // Updated
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimens.spacingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: AppDimens.spacing20.h),
              const AuthHeaderImage(
                backgroundAsset: AppAssets.background,
                foregroundAsset: AppAssets.woman,
              ),
              const AuthTitle(
                title: AppStrings.bioAction,
                topPadding: AppDimens.spacing60,
              ),
              SizedBox(height: AppDimens.spacing24.h),
              const SignInForm(),
            ],
          ),
        ),
      ),
    );
  }
}