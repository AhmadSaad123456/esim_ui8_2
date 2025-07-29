import 'package:flutter/material.dart';
import '../../constants/app_assets.dart';
import 'input_field.dart';

class PasswordInputWidget extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;

  const PasswordInputWidget({
    super.key,
    this.controller,
    this.hintText = 'Password',
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InputField(
      controller: controller,
      keyboardType: TextInputType.visiblePassword,
      hintText: hintText,
      iconAsset: AppAssets.password,
      obscureText: true,
      onChanged: onChanged,
    );
  }
}
