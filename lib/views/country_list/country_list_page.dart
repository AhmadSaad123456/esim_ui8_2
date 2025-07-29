import 'package:esim_ui8/views/country_list/widgets/custom_bottom_navbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../constants/app_assets.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_strings.dart';

class CountryListPage extends StatefulWidget {
  const CountryListPage({Key? key}) : super(key: key);

  @override
  _CountryListPageState createState() => _CountryListPageState();
}

class _CountryListPageState extends State<CountryListPage> {
  static const String _fontFamily = 'Afacad';
  int _currentIndex = 0; // Default to "Home" tab

  void _onNavTap(int index) {
    setState(() => _currentIndex = index);
    // TODO: Handle navigation to other pages based on index
  }

  // List of countries
  final List<Map<String, String>> _countries = const [
    {'name': 'United Kingdom', 'flag': AppAssets.unitedKingdomFlag},
    {'name': 'Romania', 'flag': AppAssets.romaniaFlag},
    {'name': 'Argentina', 'flag': AppAssets.argentinaFlag},
    {'name': 'Bahrain', 'flag': AppAssets.bahrainFlag},
    {'name': 'Brazil', 'flag': AppAssets.brazilFlag},
    {'name': 'India', 'flag': AppAssets.indiaFlag},
    {'name': 'Japan', 'flag': AppAssets.japanFlag},
    {'name': 'Yemen', 'flag': AppAssets.yemenFlag},
    {'name': 'Sahrawi arab', 'flag': AppAssets.sahrawiFlag},
    {'name': 'Switzer land', 'flag': AppAssets.switzerlandFlag},
  ];

  Widget _buildCountryCard(Map<String, String> country) {
    return GestureDetector(
      onTap: () {
        // TODO: Handle country tap if needed
      },
      child: Container(
        height: AppSizes.buttonHeight,
        decoration: BoxDecoration(
          color: AppColors.countryCardBackground,
          borderRadius: BorderRadius.circular(AppSizes.countryCardBorderRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.spacingSmall),
        child: Row(
          children: [
            SvgPicture.asset(
              country['flag']!,
              width: AppSizes.countryFlagSize,
              height: AppSizes.countryFlagSize,
            ),
            const SizedBox(width: AppSizes.spacingMediumSmall),
            Expanded(
              child: Text(
                country['name']!,
                style: const TextStyle(
                  fontSize: AppSizes.fontSizeMediumSmall,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textGray,
                  fontFamily: _fontFamily,
                ),
              ),
            ),
            SvgPicture.asset(
              AppAssets.arrowLeft, // updated
              width: AppSizes.contactIconSizeSmall,
              height: AppSizes.contactIconSizeSmall,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          AppStrings.countryListTitle,
          style: TextStyle(
            fontSize: AppSizes.fontSizeLarge,
            fontWeight: FontWeight.w600,
            fontFamily: _fontFamily,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(
          vertical: AppSizes.mediumPadding,
          horizontal: AppSizes.marginHorizontal,
        ),
        itemCount: _countries.length,
        separatorBuilder: (_, __) => const SizedBox(height: AppSizes.spacingSmall),
        itemBuilder: (context, index) => _buildCountryCard(_countries[index]),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
