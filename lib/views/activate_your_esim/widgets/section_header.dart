import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String description;
  final int titleMaxLines;
  final int descriptionMaxLines;
  final double titleFontSize;
  final double descriptionFontSize;
  final double verticalSpacing;

  const SectionHeader({
    super.key,
    required this.title,
    required this.description,
    this.titleMaxLines = 1,
    this.descriptionMaxLines = 1,
    this.titleFontSize = AppDimens.fontSizeL,
    this.descriptionFontSize = AppDimens.fontSizeS,
    this.verticalSpacing = AppDimens.spaceXS,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoSizeText(
          title,
          style: TextStyle(
            fontFamily: 'Afacad',
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
            fontSize: titleFontSize.sp,
            height: 1.1,
          ),
          maxLines: titleMaxLines,
          presetFontSizes: [
            titleFontSize.sp,
            titleFontSize.sp - 1,
            titleFontSize.sp - 2
          ],
        ),
        SizedBox(height: verticalSpacing.h),
        AutoSizeText(
          description,
          style: TextStyle(
            fontFamily: 'Afacad',
            fontWeight: FontWeight.w400,
            color: AppColors.textGray,
            fontSize: descriptionFontSize.sp,
            height: descriptionMaxLines > 1 ? 1.5 : 1,
          ),
          maxLines: descriptionMaxLines,
          presetFontSizes: [
            descriptionFontSize.sp,
            descriptionFontSize.sp - 1,
            descriptionFontSize.sp - 2
          ],
        ),
      ],
    );
  }
}