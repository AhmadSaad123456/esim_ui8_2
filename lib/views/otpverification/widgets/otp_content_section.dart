import 'package:auto_size_text/auto_size_text.dart';
import 'package:esim_ui8/views/otpverification/widgets/otp_digit_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';
import '../../widgets/continue_button.dart';
import '../../home_screen/home_screen_page.dart';

class OtpContentSection extends StatelessWidget {
  final List<TextEditingController> controllers;

  const OtpContentSection({
    Key? key,
    required this.controllers,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: OtpConstants.contentHorizontalPadding.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(),
          SizedBox(height: OtpConstants.afterTitleSpacing.h),
          _buildSubtitle(),
          SizedBox(height: OtpConstants.afterSubtitleSpacing.h),
          _buildOtpInputSection(context), // Pass context here
          SizedBox(height: OtpConstants.afterOtpSpacing.h),
          _buildSubmitButton(context),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return AutoSizeText(
      AppStrings.bio4Action,
      textAlign: TextAlign.start,
      style: AppTextStyles.titleStyle,
      maxLines: 1,
    );
  }

  Widget _buildSubtitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.enterOtpMessage,
          style: TextStyle(
            fontFamily: AppFonts.afacad,
            fontWeight: FontWeight.normal,
            fontSize: AppSizes.fontSizeSmall.sp,
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: OtpConstants.subtitleSpacing.h),
        Text(
          AppStrings.otpExampleEmail,
          style: TextStyle(
            fontFamily: AppFonts.afacad,
            fontWeight: FontWeight.w500,
            fontSize: AppSizes.fontSizeSmall.sp,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  // Accept context as parameter
  Widget _buildOtpInputSection(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          controllers.length,
              (index) => OtpDigitBox(
            controller: controllers[index],
            onChanged: (value) {
              // Handle OTP change directly here
              if (value.isNotEmpty && index < controllers.length - 1) {
                FocusScope.of(context).nextFocus();
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ContinueButton(
        hint: AppStrings.submit,
        onPressed: () => _verifyOtpAndNavigate(context),
      ),
    );
  }

  void _verifyOtpAndNavigate(BuildContext context) {
    final otp = controllers.map((c) => c.text).join();
    debugPrint('Entered OTP: $otp');

    if (otp.length == controllers.length) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      debugPrint('Please enter complete OTP');
    }
  }
}

class OtpConstants {
  static const double afterTitleSpacing = AppSizes.spacing19;
  static const double afterSubtitleSpacing = AppSizes.spacing30;
  static const double afterOtpSpacing = AppSizes.spacing30;
  static const double subtitleSpacing = AppSizes.spacing4;
  static const double contentHorizontalPadding = AppSizes.spacing15;
}