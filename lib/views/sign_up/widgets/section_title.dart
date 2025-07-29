import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  static const double _titleTopPadding = 60;
  static const double _horizontalTextPadding = 15;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: _titleTopPadding.h,
        left: _horizontalTextPadding.w,
        right: _horizontalTextPadding.w,
      ),
      child: Row(
        children: [
          Expanded(
            child: AutoSizeText(
              title,
              maxLines: 1,
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}