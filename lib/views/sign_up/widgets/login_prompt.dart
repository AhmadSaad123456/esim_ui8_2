import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_strings.dart';

class LoginPrompt extends StatelessWidget {
  const LoginPrompt({super.key});

  void _handleLoginTap(BuildContext context) {
    debugPrint('Login tapped');
    Navigator.pushNamed(context, '/signin');
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AutoSizeText.rich(
        TextSpan(
          children: [
            TextSpan(
              text: AppStrings.bioPrefix,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Colors.grey[600],
              ),
            ),
            TextSpan(
              text: AppStrings.bioAction,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Colors.blue,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => _handleLoginTap(context),
            ),
          ],
        ),
        maxLines: 1,
        textAlign: TextAlign.center,
      ),
    );
  }
}