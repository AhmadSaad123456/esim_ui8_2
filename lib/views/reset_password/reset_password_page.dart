import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../router/app_router.dart';
import 'widgets/reset_password_app_bar.dart';
import 'widgets/reset_password_content.dart';
import 'widgets/reset_password_header_image.dart';

class ResetPasswordPage extends StatelessWidget {
  static const double _topSpacing = 20;
  static const double _afterImageSpacing = 60;
  static const double _horizontalPadding = 15;
  static const String routeName = AppRouter.resetPassword; // Added routeName

  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ResetPasswordAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: _horizontalPadding.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: _topSpacing.h),
              const ResetPasswordHeaderImage(),
              SizedBox(height: _afterImageSpacing.h),
              const ResetPasswordContent(),
            ],
          ),
        ),
      ),
    );
  }
}