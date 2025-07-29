import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';

class OtpAppBar extends StatelessWidget implements PreferredSizeWidget {
  const OtpAppBar({Key? key}) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
    );
  }
}