import 'package:esim_ui8/constants/app_assets.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_colors.dart';
import '../../constants/dimens.dart';
import '../../constants/app_text_styles.dart';

class ContinueButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String hint;

  const ContinueButton({super.key, required this.hint, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 331.w,
      height: AppDimens.buttonHeight.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.cardBorderRadius),
          ),
          elevation: 0,
        ),
        child: Text(
          hint,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}