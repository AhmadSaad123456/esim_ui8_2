// lib/views/manual_your_esim/manual_your_esim_page.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../details/widgets/app_header_main.dart';
import '../../constants/app_strings.dart';
import '../widgets/shared_bottom_button.dart';
import '../widgets/menu_scaffold.dart';

import 'widgets/warning_banner.dart';
import 'widgets/install_esim_container.dart';
import 'widgets/installation_guide.dart';
import 'widgets/step1_instructions.dart';
import 'widgets/step2_header.dart';
import 'widgets/network_card.dart';
import 'widgets/setup_instructions.dart';
import 'widgets/instruction_video_header.dart';
import 'widgets/video_player.dart';

class ManualYourEsimPage extends StatelessWidget {
  const ManualYourEsimPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MenuScaffold(
      backgroundColor: Colors.white,
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Wrap in Builder so toggleMenu is available
                Builder(builder: (innerCtx) {
                  return AppHeaderMain(
                    onProfileTap: innerCtx.toggleMenu!,
                    userName: AppStrings.jhonHead,
                    balance: AppStrings.demoBalance,
                  );
                }),
                SizedBox(height: 15.h),
                const WarningBanner(),
                const InstallEsimContainer(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 15.h),
                      const InstallationGuide(),
                      SizedBox(height: 20.h),
                      const Step1Instructions(),
                      SizedBox(height: 30.h),
                      const Step2Header(),
                      SizedBox(height: 15.h),
                      const NetworkCard(),
                      SizedBox(height: 30.h),
                      const SetupInstructions(),
                      SizedBox(height: 64.h),
                      const InstructionVideoHeader(),
                      SizedBox(height: 40.h),
                      const VideoPlayer(),
                      SizedBox(height: 100.h),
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
                // TODO: Add activation logic
              },
            ),
          ),
        ],
      ),
    );
  }
}
