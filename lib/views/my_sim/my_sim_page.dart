// my_sim_page.dart
import 'package:esim_ui8/views/widgets/menu_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:auto_size_text/auto_size_text.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/dimens.dart'; // Updated import
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';
import '../../../views/widgets/esim_card.dart';
import '../details/details_page.dart';
import '../details/widgets/app_header_main.dart';

class CurrentEsim extends StatefulWidget {
  const CurrentEsim({super.key});

  @override
  CurrentEsimState createState() => CurrentEsimState();
}

class CurrentEsimState extends State<CurrentEsim> {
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
          Builder(builder: (innerCtx) {
            return GestureDetector(
              onTap: innerCtx.toggleMenu!,
              child: AppHeaderMain(
                userName: 'Ahmad Saad',
                balance: '\$12.34',
              ),
            );
          }),
          SizedBox(height: AppDimens.spacing21.h),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: AppDimens.marginHorizontal.w),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _selectedTabIndex = 0),
                    child: Container(
                      height: 48.h,
                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(AppDimens.cardBorderRadius.r),
                        color: _selectedTabIndex == 0
                            ? AppColors.esimCardBackground
                            : AppColors.scaffoldBackground,
                      ),
                      child: Center(
                        child: Text(
                          AppStrings.currentESims,
                          style: AppTextStyles.tabTextStyle.copyWith(
                            fontSize: AppDimens.fontSizeS.sp,
                            color: _selectedTabIndex == 0
                                ? AppColors.textGray
                                : AppColors.secondaryText,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppDimens.spacing21.w),
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _selectedTabIndex = 1),
                    child: Container(
                      height: 48.h,
                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(AppDimens.cardBorderRadius.r),
                        color: _selectedTabIndex == 1
                            ? AppColors.esimCardBackground
                            : AppColors.scaffoldBackground,
                      ),
                      child: Center(
                        child: Text(
                          AppStrings.archivedESims,
                          style: AppTextStyles.tabTextStyle.copyWith(
                            fontSize: AppDimens.fontSizeS.sp,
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
          SizedBox(height: AppDimens.spacing21.h),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppDimens.pageHorizontalPadding.w),
                child: Column(
                  children: [
                    for (int index = 0; index < esimCards.length; index++)
                      Padding(
                        padding: EdgeInsets.only(bottom: AppDimens.spaceS.h),
                        child: ESimCard(
                          title: esimCards[index]['title'] as String,
                          logo: esimCards[index]['logo'] as String,
                          countries: esimCards[index]['countries'] as String,
                          dataPlan: esimCards[index]['dataPlan'] as String,
                          validity: esimCards[index]['validity'] as String,
                          price: esimCards[index]['price'] as String,
                          color: esimCards[index]['color'] as Color,
                          onDetailsPressed: () {
                            if (index == 0) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const EsimDetails(),
                                ),
                              );
                            } else {
                              debugPrint(
                                  'Details pressed for ${esimCards[index]['title']}');
                            }
                          },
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
}