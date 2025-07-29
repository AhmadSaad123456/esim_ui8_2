import 'package:flutter/material.dart';
import '../../../constants/app_assets.dart';
import '../../widgets/input_field.dart';

class MobileNumberInputWidget extends StatelessWidget {
  final TextEditingController? controller;

  const MobileNumberInputWidget({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    return InputField(
      controller: controller,
      keyboardType: TextInputType.phone,
      hintText: 'Mobile',
      iconAsset: AppAssets.mobile,
    );
  }
}