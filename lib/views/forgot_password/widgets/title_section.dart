// title_section.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/dimens.dart';

class TitleSection extends StatelessWidget {
  final String title;
  final String subtitle;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;
  final double horizontalPadding;

  const TitleSection({
    super.key,
    required this.title,
    required this.subtitle,
    required this.titleStyle,
    required this.subtitleStyle,
    this.horizontalPadding = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            title,
            textAlign: TextAlign.start,
            style: titleStyle,
            maxLines: 1,
          ),
          SizedBox(height: AppDimens.spaceS.h),
          AutoSizeText(
            subtitle,
            style: subtitleStyle,
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}