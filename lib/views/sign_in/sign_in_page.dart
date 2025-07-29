import 'package:esim_ui8/views/sign_in/widgets/auth_header_image.dart';
import 'package:esim_ui8/views/sign_in/widgets/auth_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_assets.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_sizes.dart';
import 'widgets/sign_in_form.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.mediumPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              const AuthHeaderImage(
                backgroundAsset: AppAssets.background,
                foregroundAsset: AppAssets.woman,
              ),
              const AuthTitle(
                title: AppStrings.bioAction,
                topPadding: 60,
              ),
              SizedBox(height: 24.h),
              const SignInForm(),
            ],
          ),
        ),
      ),
    );
  }
}