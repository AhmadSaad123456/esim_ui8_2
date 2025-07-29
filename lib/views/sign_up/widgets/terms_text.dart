import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_strings.dart';

class TermsText extends StatelessWidget {
  static const double _horizontalTextPadding = 15;

  const TermsText({super.key});

  void _handleTermsTap() {
    debugPrint('Terms and conditions tapped');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: _horizontalTextPadding.w),
      child: AutoSizeText.rich(
        TextSpan(
          children: [
            TextSpan(
              text: AppStrings.infoPrefix,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.normal,
                color: Colors.grey[600],
              ),
            ),
            TextSpan(
              text: AppStrings.infoAction,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.normal,
                color: Colors.blue,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = _handleTermsTap,
            ),
          ],
        ),
        maxLines: 2,
        textAlign: TextAlign.center,
      ),
    );
  }
}