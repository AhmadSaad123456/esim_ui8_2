// lib/views/activate_esim/activate_esim_page.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_strings.dart';

import '../details/widgets/app_header_main.dart';
import '../widgets/menu_scaffold.dart';
import '../widgets/shared_bottom_button.dart';

import 'widgets/warning_banner.dart';
import 'widgets/section_header.dart';
import 'widgets/network_card.dart';
import 'widgets/video_player_with_play_button.dart';

class ActivateESimPage extends StatelessWidget {
  const ActivateESimPage({Key? key}) : super(key: key);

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
                // Wrap header in Builder so toggleMenu is found under MenuScaffold
                Builder(builder: (innerCtx) {
                  return AppHeaderMain(
                    onProfileTap: innerCtx.toggleMenu!,
                    userName: AppStrings.jhonHead,
                    balance: AppStrings.demoBalance,
                  );
                }),
                SizedBox(height: AppSizes.spacing15.h),
                const WarningBanner(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingPageHorizontal.w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: AppSizes.spacing15.h),
                      SectionHeader(
                        title: AppStrings.installationGuide,
                        description: AppStrings.installationGuideSteps,
                        descriptionMaxLines: 6,
                        descriptionFontSize: AppSizes.fontSizeExtraSmall,
                      ),
                      SizedBox(height: AppSizes.spacing20.h),
                      SectionHeader(
                        title: AppStrings.step1Title,
                        description: AppStrings.step1Description,
                        descriptionFontSize: AppSizes.fontSizeSmall,
                      ),
                      SizedBox(height: AppSizes.spacing30.h),
                      SectionHeader(
                        title: AppStrings.step2Title,
                        description: AppStrings.step2Description,
                        descriptionMaxLines: 2,
                      ),
                      SizedBox(height: AppSizes.spacing15.h),
                      const NetworkCard(),
                      SizedBox(height: AppSizes.spacing32.h),
                      SectionHeader(
                        title: AppStrings.setupInstructionsTitle,
                        description: AppStrings.setupInstructionsSteps,
                        descriptionMaxLines: 5,
                        titleFontSize: AppSizes.fontSizeSmall,
                        verticalSpacing: AppSizes.spacingExtraSmall,
                      ),
                      SizedBox(height: AppSizes.spacing64.h),
                      SectionHeader(
                        title: AppStrings.instructionVideo,
                        description: '',
                        titleMaxLines: 1,
                      ),
                      SizedBox(height: AppSizes.spacing40.h),
                      const VideoPlayerWithPlayButton(),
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
                // TODO: handle activation
              },
            ),
          ),
        ],
      ),
    );
  }
}
