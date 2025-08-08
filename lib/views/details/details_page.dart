import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../constants/app_assets.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_fonts.dart';
import '../../constants/dimens.dart';
import '../../utils/image_utils.dart';
import '../nested_screen_scaffold/nested_screen_scaffold.dart';
import '../widgets/menu_scaffold.dart';
import 'widgets/airtel_card_widget.dart';
import 'widgets/data_usage_card_widget.dart';
import 'widgets/my_package_card_widget.dart';
import 'widgets/package_item_widget.dart';
import 'widgets/app_header_main.dart';

class EsimDetails extends StatefulWidget {
  const EsimDetails({super.key});

  @override
  EsimDetailsState createState() => EsimDetailsState();
}

class EsimDetailsState extends State<EsimDetails> {
  final List<Map<String, dynamic>> packages = [
    {
      'title': AppStrings.providerName,
      'data': AppStrings.dataPlan,
      'validity': AppStrings.validity,
      'country': AppStrings.countryName,
      'price': AppStrings.examplePrice,
      'color': AppColors.esimCard,
      'icon': AppAssets.item1,
    },
    {
      'title': AppStrings.tMobileProvider,
      'data': AppStrings.dataPlan,
      'validity': AppStrings.validity,
      'country': AppStrings.bahrainCountry,
      'price': AppStrings.examplePrice,
      'color': const Color(0xFFD6F2E5),
      'icon': AppAssets.item2,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MenuScaffold(
      backgroundColor: AppColors.backgroundLight,
      child: NestedScreenScaffold(
        backgroundColor: AppColors.backgroundLight,
        // REMOVED SAFE AREA PARAMETERS
        toolbarPadding:
        EdgeInsets.symmetric(horizontal: AppDimens.marginHorizontal.w),
        trailing: Builder(
          builder: (innerCtx) => GestureDetector(
            onTap: innerCtx.toggleMenu!,
            child: AppHeaderMain(
              onProfileTap: () => innerCtx.toggleMenu!(),
              userName: AppStrings.jhonHead,
              balance: AppStrings.examplePrice,
            ),
          ),
        ),
        child: Padding(
          padding:
          EdgeInsets.symmetric(horizontal: AppDimens.spacingMediumSmall.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AirtelCardWidget(
                        onMoreDetailsPressed: () =>
                            debugPrint('More details pressed'),
                      ),
                      SizedBox(height: 20.h),
                      MyPackageCardWidget(
                        onActivePressed: () =>
                            debugPrint('Active pressed'),
                      ),
                      SizedBox(height: AppDimens.spaceM.h),
                      const DataUsageCardWidget(),
                      SizedBox(height: AppDimens.spaceM.h),
                      AutoSizeText(
                        AppStrings.morePackage,
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: AppFonts.primary,
                          color: AppColors.textPrimary,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppDimens.spacing18.h),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: packages.length,
                        separatorBuilder: (_, __) =>
                            SizedBox(height: AppDimens.spaceM.h),
                        itemBuilder: (ctx, index) {
                          final pkg = packages[index];
                          return PackageItemWidget(
                            icon: pkg['icon'] as String,
                            title: pkg['title'] as String,
                            data: pkg['data'] as String,
                            validity: pkg['validity'] as String,
                            country: pkg['country'] as String,
                            price: pkg['price'] as String,
                            color: pkg['color'] as Color,
                          );
                        },
                      ),
                      SizedBox(height: 40.h),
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
}