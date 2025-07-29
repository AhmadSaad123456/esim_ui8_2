import 'package:flutter/material.dart';
import '../../../constants/app_assets.dart';
import '../../widgets/input_field.dart';

class FullNameInputWidget extends StatelessWidget {
  final TextEditingController? controller;

  const FullNameInputWidget({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    return InputField(
      controller: controller,
      keyboardType: TextInputType.name,
      hintText: 'Full name',
      iconAsset: AppAssets.user,
    );
  }
}