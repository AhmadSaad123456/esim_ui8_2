import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/app_colors.dart';
import '../../constants/dimens.dart';
import '../../constants/app_strings.dart';
import '../details/widgets/app_header_main.dart';
import 'menu_scaffold.dart';
import 'shared_bottom_button.dart';
import 'warning_banner.dart';
import '../nested_screen_scaffold/nested_screen_scaffold.dart';

class ESimSetupPage extends StatelessWidget {
  const ESimSetupPage({
    super.key,
    required this.content,
    required this.onBottomButtonPressed,
    this.backgroundColor = AppColors.scaffoldBackground,
    this.bottomButtonText = AppStrings.activate,
  });

  final Widget content;
  final VoidCallback onBottomButtonPressed;
  final Color backgroundColor;
  final String bottomButtonText;

  @override
  Widget build(BuildContext context) {
    return MenuScaffold(
      backgroundColor: backgroundColor,
      child: NestedScreenScaffold(
        backgroundColor: backgroundColor,
        // put your header into the expanding `title:` slot
        trailing: Builder(builder: (innerCtx) {
          return Padding(
            padding: EdgeInsets.symmetric(),
            child: AppHeaderMain(
              onProfileTap: innerCtx.toggleMenu!,
              userName: AppStrings.jhonHead,
              balance: AppStrings.demoBalance,
            ),
          );
        }),
        // no trailing here (unless you want an extra icon on the right)
        toolbarPadding: EdgeInsets.only(
          top: AppDimens.spacing15.h,
          left: AppDimens.marginHorizontal.w,
          right: AppDimens.marginHorizontal.w,
        ),
        safeAreaTop: true,
        safeAreaBottom: true,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppDimens.spacing15.h),
                  const WarningBanner(message: AppStrings.eSimWarningMessage),
                  content,
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SharedBottomButton(
                onPressed: onBottomButtonPressed,
                text: bottomButtonText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
