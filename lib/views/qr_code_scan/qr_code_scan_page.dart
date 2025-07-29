// lib/views/qr_code_scan/qr_code_scan_page.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_sizes.dart';

import '../details/widgets/app_header_main.dart';
import '../widgets/shared_bottom_button.dart';
import '../widgets/menu_scaffold.dart';

import 'widgets/warning_banner.dart';
import 'widgets/qr_code_container.dart';
import 'widgets/installation_guide.dart';
import 'widgets/step1_instructions.dart';
import 'widgets/step2_header.dart';
import 'widgets/network_card.dart';
import 'widgets/setup_instructions.dart';
import 'widgets/instruction_video_header.dart';
import 'widgets/video_player.dart';

class QrCodeScanPage extends StatelessWidget {
  const QrCodeScanPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MenuScaffold(
      backgroundColor: AppColors.scaffoldBackground,
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Wrap in Builder so toggleMenu is available under MenuScaffold
                Builder(builder: (innerCtx) {
                  return AppHeaderMain(
                    onProfileTap: innerCtx.toggleMenu!,
                    userName: AppStrings.jhonHead,
                    balance: AppStrings.demoBalance,
                  );
                }),
                SizedBox(height: AppSizes.spacing15.h),
                const WarningBanner(),
                const QrCodeContainer(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingPageHorizontal.w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: AppSizes.spacing15.h),
                      const InstallationGuide(),
                      SizedBox(height: AppSizes.spacing20.h),
                      const Step1Instructions(),
                      SizedBox(height: AppSizes.spacing30.h),
                      const Step2Header(),
                      SizedBox(height: AppSizes.spacing15.h),
                      const NetworkCard(),
                      SizedBox(height: AppSizes.spacing32.h),
                      const SetupInstructions(),
                      SizedBox(height: AppSizes.spacing64.h),
                      const InstructionVideoHeader(),
                      SizedBox(height: AppSizes.spacing40.h),
                      const VideoPlayer(),
                      SizedBox(height: AppSizes.spacing100.h),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SharedBottomButton(
              onPressed: () {
                // TODO: implement scan/confirm logic
              },
            ),
          ),
        ],
      ),
    );
  }
}
