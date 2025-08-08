import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart';

class NetworkInfoRow extends StatelessWidget {
  final String title;
  final String value;

  const NetworkInfoRow({
    super.key,
    required this.title,
    required this.value,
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
            fontWeight: FontWeight.w400,
            color: AppColors.textGray,
            fontSize: AppDimens.fontSizeS.sp,
            height: 1.5,
          ),
          maxLines: 1,
          presetFontSizes: [
            AppDimens.fontSizeS.sp,
            AppDimens.fontSizeS.sp - 1,
            AppDimens.fontSizeS.sp - 2
          ],
        ),
        SizedBox(height: AppDimens.spaceXS.h),
        AutoSizeText(
          value,
          style: TextStyle(
            fontFamily: 'Afacad',
            fontWeight: FontWeight.w700,
            color: AppColors.textGray,
            fontSize: AppDimens.fontSizeM.sp,
            height: 1.1,
          ),
          maxLines: 1,
          presetFontSizes: [
            AppDimens.fontSizeM.sp,
            AppDimens.fontSizeM.sp - 1,
            AppDimens.fontSizeM.sp - 2
          ],
        ),
      ],
    );
  }
}