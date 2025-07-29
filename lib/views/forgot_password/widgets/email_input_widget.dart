import 'package:flutter/material.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_strings.dart';
import '../../widgets/input_field.dart';

class EmailInputWidget extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;

  const EmailInputWidget({
    super.key,
    this.controller,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return InputField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      hintText: hintText ?? AppStrings.emailHint,
      iconAsset: AppAssets.message,
    );
  }
}