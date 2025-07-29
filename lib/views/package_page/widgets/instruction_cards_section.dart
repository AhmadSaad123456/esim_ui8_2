import 'package:flutter/material.dart';
import 'package:esim_ui8/constants/app_sizes.dart';
import 'package:esim_ui8/constants/app_strings.dart';
import 'package:esim_ui8/constants/app_assets.dart';
import 'package:esim_ui8/views/activate_your_esim/activate_your_esim_page.dart';
import 'package:esim_ui8/views/manual_your_esim/manual_your_esim_page.dart';
import 'package:esim_ui8/views/qr_code_scan/qr_code_scan_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'instruction_card.dart';

class InstructionCardsSection extends StatelessWidget {
  const InstructionCardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final instructions = [
      InstructionItem(
        title: AppStrings.activateYourESim,
        description: AppStrings.activateYourESimDesc,
        icon: AppAssets.archery,
        action: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ActivateESimPage()),
        ),
      ),
      InstructionItem(
        title: AppStrings.installYourESim,
        description: AppStrings.installYourESimDesc,
        icon: AppAssets.qrcode,
        action: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const QrCodeScanPage()),
        ),
      ),
      InstructionItem(
        title: AppStrings.manualYourESim,
        description: AppStrings.manualYourESimDesc,
        icon: AppAssets.info,
        action: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ManualYourEsimPage()),
        ),
      ),
      InstructionItem(
        title: AppStrings.downloadPdfGuide,
        description: AppStrings.downloadPdfGuideDesc,
        icon: AppAssets.file,
        action: () {}, // No action
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.marginHorizontal.w),
      child: Column(
        children: instructions
            .map((item) => InstructionCard(item: item))
            .toList(),
      ),
    );
  }
}