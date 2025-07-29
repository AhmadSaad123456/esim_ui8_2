// logout_popup_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_fonts.dart';
import '../../../constants/app_strings.dart';

class LogoutDialog extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onLogout;

  const LogoutDialog({
    super.key,
    required this.onCancel,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: GestureDetector(
          onTap: onCancel,
          child: Container(
            color: Colors.black.withOpacity(0.76),
            child: Center(
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: Colors.white,
                  ),
                  margin: EdgeInsets.symmetric(horizontal: 21.w),
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 33.h),
                        child: Text(
                          AppStrings.areYouSureLogout,
                          style: TextStyle(
                            fontFamily: AppFonts.afacad,
                            color: AppColors.textPrimary,
                            fontSize: 22.sp, // Added .sp
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _buildButton(
                              text: AppStrings.cancel,
                              textColor: AppColors.textPrimary,
                              borderColor: AppColors.textPrimary,
                              onTap: onCancel,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _buildButton(
                              text: AppStrings.logout,
                              textColor: AppColors.chipRed,
                              borderColor: AppColors.chipRed,
                              onTap: onLogout,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton({
    required String text,
    required Color textColor,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 40.h,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor, width: 1),
          borderRadius: BorderRadius.circular(5.r),
          color: Colors.white,
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontFamily: AppFonts.afacad,
            color: textColor,
            fontSize: text == AppStrings.cancel ? 18.sp : 14.sp, // Added .sp
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}