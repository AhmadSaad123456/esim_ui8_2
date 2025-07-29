import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../details/widgets/app_header_main.dart';
import '../widgets/menu_scaffold.dart';
import 'widgets/installation_guide_section.dart';
import 'widgets/instruction_cards_section.dart';
import 'widgets/support_section.dart';

class PackagePage extends StatefulWidget {
  const PackagePage({Key? key}) : super(key: key);

  @override
  _PackagePageState createState() => _PackagePageState();
}

class _PackagePageState extends State<PackagePage> {
  @override
  Widget build(BuildContext context) {
    return MenuScaffold(
      backgroundColor: AppColors.backgroundLight,
      child: Column(
        children: [
          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: AppSizes.spacing30.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 0.w, vertical: 12.h),
                    child: AppHeaderMain(
                      onProfileTap: context.toggleMenu,
                      userName: AppStrings.jhonHead,
                      balance: AppStrings.demoBalance,
                    ),
                  ),
                  SizedBox(height: AppSizes.spacing32.h),
                  const InstallationGuideSection(),
                  SizedBox(height: AppSizes.spacing24.h),
                  const InstructionCardsSection(),
                  SizedBox(height: AppSizes.spacing10.h),
                  const SupportSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}