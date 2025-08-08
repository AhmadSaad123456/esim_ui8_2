import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../constants/app_assets.dart';
import '../../constants/dimens.dart';
import '../../router/app_router.dart';
import '../forgot_password/widgets/header_image.dart';
import 'widgets/otp_app_bar.dart';
import 'widgets/otp_content_section.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({Key? key}) : super(key: key);
  static const String routeName = AppRouter.otpVerification;

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  static const int _otpLength = 4;
  final List<TextEditingController> _controllers = List.generate(
    _otpLength,
        (_) => TextEditingController(),
  );

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const OtpAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: OtpConstants.horizontalPadding.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: OtpConstants.topSpacing.h),
              _buildHeaderImage(),
              SizedBox(height: OtpConstants.afterImageSpacing.h),
              OtpContentSection(controllers: _controllers),
            ],
          ),
        ),
      ),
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
}

class OtpConstants {
  static const double topSpacing = AppDimens.spacing20;
  static const double afterImageSpacing = AppDimens.spacing60;
  static const double horizontalPadding = AppDimens.spacing15;
}