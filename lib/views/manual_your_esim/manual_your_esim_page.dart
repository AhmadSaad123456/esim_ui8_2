// manual_your_esim_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/dimens.dart'; // Updated import
import '../widgets/esim_setup_page.dart';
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
    return ESimSetupPage(
      backgroundColor: Colors.white,
      onBottomButtonPressed: () {
        // Add activation logic
      },
      content: Column(
        children: [
          const InstallEsimContainer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.spacing20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: AppDimens.spacing15.h),
                const InstallationGuide(),
                SizedBox(height: AppDimens.spacing20.h),
                const Step1Instructions(),
                SizedBox(height: AppDimens.spacing30.h),
                const Step2Header(),
                SizedBox(height: AppDimens.spacing15.h),
                const NetworkCard(),
                SizedBox(height: AppDimens.spacing30.h),
                const SetupInstructions(),
                SizedBox(height: AppDimens.spacing64.h),
                const InstructionVideoHeader(),
                SizedBox(height: AppDimens.spacing40.h),
                const VideoPlayer(),
                SizedBox(height: AppDimens.spacing100.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}