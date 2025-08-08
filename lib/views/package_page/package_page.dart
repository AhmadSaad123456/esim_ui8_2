import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/dimens.dart';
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
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: AppDimens.spacing30.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 0.w, vertical: 0.h),
                    child: AppHeaderMain(
                      onProfileTap: context.toggleMenu,
                      userName: AppStrings.jhonHead,
                      balance: AppStrings.demoBalance,
                    ),
                  ),
                  SizedBox(height: AppDimens.spacingSmall.h),
                  const InstallationGuideSection(),
                  SizedBox(height: AppDimens.spacing24.h),
                  const InstructionCardsSection(),
                  SizedBox(height: AppDimens.spacing10.h),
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