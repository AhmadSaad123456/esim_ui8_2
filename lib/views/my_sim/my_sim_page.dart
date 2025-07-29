// lib/views/home_screen/widgets/current_esim.dart

import 'package:esim_ui8/views/widgets/menu_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'dart:ui';

import '../../constants/app_assets.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/image_utils.dart';
import '../details/details_page.dart';
import '../details/widgets/app_header_main.dart';

class CurrentEsim extends StatefulWidget {
  const CurrentEsim({Key? key}) : super(key: key);

  @override
  CurrentEsimState createState() => CurrentEsimState();
}

class CurrentEsimState extends State<CurrentEsim>
    with SingleTickerProviderStateMixin {
  int _selectedTabIndex = 0;

  final List<Map<String, dynamic>> esimCards = [
    {
      "title": AppStrings.providerName,
      "logo": AppAssets.item1,
      "countries": AppStrings.thirteenCountries,
      "dataPlan": AppStrings.dataPlan,
      "validity": AppStrings.validity,
      "price": AppStrings.examplePrice,
      "color": AppColors.esimCard,
    },
    {
      "title": AppStrings.tMobileProvider,
      "logo": AppAssets.item2,
      "countries": AppStrings.thirteenCountries,
      "dataPlan": AppStrings.dataPlan,
      "validity": AppStrings.validity,
      "price": AppStrings.examplePrice,
      "color": const Color(0xFFD6F2E5),
    },
    {
      "title": "Telstra",
      "logo": AppAssets.item3,
      "countries": AppStrings.thirteenCountries,
      "dataPlan": AppStrings.dataPlan,
      "validity": AppStrings.validity,
      "price": AppStrings.examplePrice,
      "color": const Color(0xFFE5D8F0),
    },
    {
      "title": "Vodafone",
      "logo": AppAssets.item4,
      "countries": AppStrings.thirteenCountries,
      "dataPlan": AppStrings.dataPlan,
      "validity": AppStrings.validity,
      "price": AppStrings.examplePrice,
      "color": const Color(0xFFF9E1D9),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.scaffoldBackground,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Wrap in Builder to grab the toggleMenu callback from MenuScaffold
          Builder(builder: (innerCtx) {
            return GestureDetector(
              onTap: innerCtx.toggleMenu!,
              child: AppHeaderMain(
                userName: 'Ahmad Saad',
                balance: '\$12.34',
              ),
            );
          }),
          SizedBox(height: AppSizes.spacing21.h),
          Padding(
            padding:
            EdgeInsets.symmetric(horizontal: AppSizes.marginHorizontal.w),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _selectedTabIndex = 0),
                    child: Container(
                      height: 48.h,
                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(AppSizes.cardBorderRadius.r),
                        color: _selectedTabIndex == 0
                            ? AppColors.esimCardBackground
                            : AppColors.scaffoldBackground,
                      ),
                      child: Center(
                        child: Text(
                          AppStrings.currentESims,
                          style: AppTextStyles.tabTextStyle.copyWith(
                            fontSize: 14.sp,
                            color: _selectedTabIndex == 0
                                ? AppColors.textGray
                                : AppColors.secondaryText,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSizes.spacing21.w),
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _selectedTabIndex = 1),
                    child: Container(
                      height: 48.h,
                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(AppSizes.cardBorderRadius.r),
                        color: _selectedTabIndex == 1
                            ? AppColors.esimCardBackground
                            : AppColors.scaffoldBackground,
                      ),
                      child: Center(
                        child: Text(
                          AppStrings.archivedESims,
                          style: AppTextStyles.tabTextStyle.copyWith(
                            fontSize: 14.sp,
                            color: _selectedTabIndex == 1
                                ? AppColors.textGray
                                : AppColors.secondaryText,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSizes.spacing21.h),
          Expanded(
            child: SingleChildScrollView(  // Wrap in SingleChildScrollView
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingPageHorizontal.w),
                child: Column(
                  children: [
                    for (int index = 0; index < esimCards.length; index++)
                      Padding(
                        padding: EdgeInsets.only(bottom: AppSizes.spacingSmall.h),
                        child: _buildEsimCard(
                          title: esimCards[index]['title'] as String,
                          logo: esimCards[index]['logo'] as String,
                          countries: esimCards[index]['countries'] as String,
                          dataPlan: esimCards[index]['dataPlan'] as String,
                          validity: esimCards[index]['validity'] as String,
                          price: esimCards[index]['price'] as String,
                          color: esimCards[index]['color'] as Color,
                          isFirst: index == 0,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEsimCard({
    required String title,
    required String logo,
    required String countries,
    required String dataPlan,
    required String validity,
    required String price,
    required Color color,
    required bool isFirst,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cardBorder, width: 1.w),
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: color,
      ),
      padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMedium.h),
      margin: EdgeInsets.only(bottom: AppSizes.spacingSmall.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: AppSizes.spacingSmall22.w),
            child: Row(
              children: [
                ImageUtils.safeImage(
                  logo,
                  AppSizes.iconSizeMediumm.w,
                  AppSizes.iconSizeMediumm.h,
                  fallbackIcon: Icons.signal_cellular_alt,
                ),
                SizedBox(width: AppSizes.spacingExtraSmall.w),
                Expanded(
                  child: AutoSizeText(
                    title,
                    maxLines: 1,
                    style: AppTextStyles.cardTitleStyle.copyWith(
                      fontSize: 15.sp,
                    ),
                  ),
                ),
                AutoSizeText(
                  countries,
                  maxLines: 1,
                  style: AppTextStyles.countryTextStyle.copyWith(
                    fontSize: 13.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSizes.spacing21.h),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: AppSizes.spacingSmall22.w),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      dataPlan,
                      maxLines: 1,
                      style: AppTextStyles.dataPlanTextStyle.copyWith(
                        fontSize: 15.sp,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    AutoSizeText(
                      validity,
                      maxLines: 1,
                      style: AppTextStyles.validityTextStyle.copyWith(
                        fontSize: 13.sp,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.only(
                      right: AppSizes.spacingSmall22.w),
                  child: AutoSizeText(
                    price,
                    maxLines: 1,
                    style: AppTextStyles.priceTextStyle.copyWith(
                      fontSize: 24.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSizes.spacing20.h),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: AppSizes.spacingSmall22.w),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => debugPrint('Top up pressed'),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                          vertical: AppSizes.buttonVerticalPadding.h),
                      side: const BorderSide(color: AppColors.refillButton),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            AppSizes.cardBorderRadius22.r),
                      ),
                    ),
                    child: AutoSizeText(
                      AppStrings.topUp,
                      maxLines: 1,
                      style: AppTextStyles.buttonTextStyle.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSizes.spacing17.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (isFirst) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EsimDetails(),
                          ),
                        );
                      } else {
                        debugPrint('Details pressed for $title');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                          vertical: AppSizes.buttonVerticalPadding.h),
                      backgroundColor: AppColors.refillButton,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            AppSizes.cardBorderRadius22.r),
                      ),
                    ),
                    child: AutoSizeText(
                      AppStrings.details,
                      maxLines: 1,
                      style: AppTextStyles.buttonTextStyle.copyWith(
                        color: AppColors.white,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}