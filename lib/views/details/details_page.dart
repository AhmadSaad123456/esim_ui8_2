// lib/views/home_screen/esim_details.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_fonts.dart';
import '../../utils/image_utils.dart';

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
      child: Container(
        width: double.infinity,
        color: AppColors.backgroundLight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Use Builder so context.toggleMenu is available
            Builder(builder: (innerContext) {
              return AppHeaderMain(
                onProfileTap: innerContext.toggleMenu!,
                userName: AppStrings.jhonHead,
                balance: AppStrings.examplePrice,
              );
            }),
            SizedBox(height: 20.h),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: AppSizes.spacingMediumSmall.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AirtelCardWidget(
                      onMoreDetailsPressed: () => debugPrint('More details pressed'),
                    ),
                    SizedBox(height: 20.h),
                    MyPackageCardWidget(
                      onActivePressed: () => debugPrint('Active pressed'),
                    ),
                    SizedBox(height: AppSizes.paddingMedium.h),
                    const DataUsageCardWidget(),
                    SizedBox(height: AppSizes.paddingMedium.h),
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
                    SizedBox(height: AppSizes.mediumSpacing.h),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: packages.length,
                      separatorBuilder: (_, __) => SizedBox(height: AppSizes.paddingMedium.h),
                      itemBuilder: (context, index) {
                        final package = packages[index];
                        return PackageItemWidget(
                          icon: package['icon'],
                          title: package['title'],
                          data: package['data'],
                          validity: package['validity'],
                          country: package['country'],
                          price: package['price'],
                          color: package['color'],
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
    );
  }
}
