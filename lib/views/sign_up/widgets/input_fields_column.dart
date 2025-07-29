import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../forgot_password/widgets/email_input_widget.dart';
import 'mobile_number_input_widget.dart';
import 'full_name_input_widget.dart';

class InputFieldsColumn extends StatelessWidget {
  static const double _inputFieldSpacing = 10;

  const InputFieldsColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Center(child: EmailInputWidget()),
        SizedBox(height: _inputFieldSpacing.h),
        const Center(child: FullNameInputWidget()),
        SizedBox(height: _inputFieldSpacing.h),
        const Center(child: MobileNumberInputWidget()),
      ],
    );
  }
}