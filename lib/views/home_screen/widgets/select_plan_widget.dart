// select_plan_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectPlanWidget extends StatelessWidget {
  const SelectPlanWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select plan",
          style: TextStyle(
            fontSize: 17.sp, // Added .sp
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 4.h), // Added .h
        Text(
          "How many days are you traveling",
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 13.sp, // Added .sp
            color: const Color(0xFF7A869A),
          ),
        ),
      ],
    );
  }
}