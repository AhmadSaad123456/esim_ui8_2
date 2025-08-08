import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DataPlanCard extends StatelessWidget {
  final String providerName;
  final String dataAmount;
  final String validity;
  final String country;
  final String price;
  final String imagePath;

  const DataPlanCard({
    super.key,
    required this.providerName,
    required this.dataAmount,
    required this.validity,
    required this.country,
    required this.price,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 70.h, // Fixed height with .h extension
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h), // Responsive padding
        child: Row(
          children: [
            // Provider Info
            Expanded(
              child: Row(
                children: [
                  // Provider Icon with error handling
                  Container(
                    width: 38.w,
                    height: 38.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFEFEF),
                      borderRadius: BorderRadius.circular(19.r),
                    ),
                    alignment: Alignment.center,
                    child: Image.asset(
                      imagePath,
                      width: 32.w,
                      height: 32.h,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.public, size: 20),
                    ),
                  ),

                  SizedBox(width: 8.w),

                  // Plan Details
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AutoSizeText(
                          providerName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF464646),
                          ),
                        ),
                        SizedBox(height: 2.h),
                        AutoSizeText(
                          "$dataAmount  :  $validity",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF7A869A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Price Info
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AutoSizeText(
                  country,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF262626),
                  ),
                ),
                SizedBox(height: 2.h),
                AutoSizeText(
                  price,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF262626),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}