import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

class AuthTitle extends StatelessWidget {
  final String title;
  final double topPadding;

  const AuthTitle({
    super.key,
    required this.title,
    required this.topPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: topPadding.h,
        left: 15.w,
        right: 15.w,
      ),
      child: AutoSizeText(
        title,
        textAlign: TextAlign.start,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black,
          fontSize: 32.sp,
        ),
        maxLines: 1,
      ),
    );
  }
}