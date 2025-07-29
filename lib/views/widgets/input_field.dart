import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class InputField extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String hintText;
  final String iconAsset;
  final bool obscureText;               // new
  final ValueChanged<String>? onChanged; // new

  const InputField({
    super.key,
    this.controller,
    required this.keyboardType,
    required this.hintText,
    required this.iconAsset,
    this.obscureText = false,           // default
    this.onChanged,                     // default
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 331.w,
      height: 56.h,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,       // wire up
        onChanged: onChanged,           // wire up
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey,
            fontSize: 14.sp,
          ),
          filled: true,
          fillColor: const Color(0xFFF8F9FD),
          contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
          prefixIcon: Padding(
            padding: EdgeInsets.all(8.w),
            child: SvgPicture.asset(
              iconAsset,
              width: 24.w,
              height: 24.h,
            ),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: 48.w,
            minHeight: 48.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide.none,
          ),
        ),
        style: TextStyle(fontSize: 16.sp),
      ),
    );
  }
}
