// saved_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../utils/image_utils.dart';

class SaveCard extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback? onComplete;
  final VoidCallback onNext;

  static const _primaryColor = Color(0xFF252525);
  static const _cardCornerRadius = 18.0;
  static const String backgroundImage = "assets/images/Layer_8.png";
  static const String foregroundImage = "assets/images/Layer_7.png";

  const SaveCard({
    super.key,
    required this.onBack,
    this.onComplete,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewPadding.bottom;
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          20.w,
          0,
          20.w,
          bottomInset + 30.h,
        ),
        child: SizedBox(
          height: 54.h,
          child: ElevatedButton(
            onPressed: onNext,
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(_cardCornerRadius),
              ),
            ),
            child: Text(
              'Add New Card',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),

      body: SafeArea(
        bottom: false,
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 32.h),
              _buildAppHeader(context),
              SizedBox(height: 32.h),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildCardStack(),
                      SizedBox(height: 36.h),
                      Center(
                        child: Column(
                          children: [
                            AutoSizeText(
                              "You don’t have any saved\ncard yet.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                color: _primaryColor,
                                height: 1.4,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            AutoSizeText(
                              "When you add a new card, your saved card\ndetails will appear here.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.normal,
                                color: _primaryColor,
                                height: 2.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 36.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: onBack,
            child: Icon(Icons.arrow_back, size: 24.w, color: _primaryColor),
          ),
          Expanded(
            child: Center(
              child: AutoSizeText(
                "Save Card",
                style: TextStyle(
                  color: _primaryColor,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: 24.w),
        ],
      ),
    );
  }

  Widget _buildCardStack() {
    return Center(
      child: SizedBox(
        width: 290.w,
        height: 311.h,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Positioned(
              bottom: 0,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(_cardCornerRadius),
                child: ImageUtils.safeImage( // Updated
                  backgroundImage,
                  290.w,
                  208.h,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              child: ImageUtils.safeImage( // Updated
                foregroundImage,
                240.w,
                218.h,
              ),
            ),
          ],
        ),
      ),
    );
  }
}