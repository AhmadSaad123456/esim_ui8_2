import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/app_sizes.dart';

class OtpDigitBox extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const OtpDigitBox({
    Key? key,
    required this.controller,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final boxSize = 68.w;
    return SizedBox(
      width: boxSize,
      height: boxSize,
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        obscureText: true,
        obscuringCharacter: '•',
        style: TextStyle(
          fontFamily: AppFonts.afacad,
          fontSize: AppSizes.fontSizeXLarge.sp,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          counterText: '',
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(boxSize / 2),
            borderSide: BorderSide(
              color: AppColors.greyColor,
              width: 1.34.w,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(boxSize / 2),
            borderSide: BorderSide(
              color: AppColors.primaryColor,
              width: 2.w,
            ),
          ),
        ),
        onChanged: onChanged,
      ),
    );
  }
}