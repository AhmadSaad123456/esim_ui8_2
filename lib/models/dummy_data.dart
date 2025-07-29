import 'dart:ui';
import 'filter_data_model.dart';
import 'destination_model.dart';
import 'country_model.dart';
import 'plan_model.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class DummyData {
  // Centralized path constants
  static const String _imagePath = 'assets/images/';
  static const String _flagPath = '${_imagePath}flags/';

  // Reusable country definitions
  static const List<Country> _europeanCountries = [
    Country(name: 'Germany', flag: '${_flagPath}germany.svg'),
    Country(name: 'France', flag: '${_flagPath}france.svg'),
    Country(name: 'Spain', flag: '${_flagPath}spain.svg'),
    Country(name: 'Italy', flag: '${_flagPath}italy.svg'),
    Country(name: 'Netherlands', flag: '${_flagPath}netherlands.svg'),
  ];

  static const List<Country> _americasCountries = [
    Country(name: 'USA', flag: '${_flagPath}usa.svg'),
    Country(name: 'Canada', flag: '${_flagPath}canada.svg'),
    Country(name: 'Mexico', flag: '${_flagPath}mexico.svg'),
    Country(name: 'Brazil', flag: '${_flagPath}brazil.svg'),
    Country(name: 'Australia', flag: '${_flagPath}australia.svg'),
  ];

  // Filter data with grouped constants
  static const List<FilterData> filterDataList = [
    FilterData(
      destinations: [
        Destination(name: 'Paris', data: '2GB', image: '${_imagePath}Untitled_11.png'),
        Destination(name: 'AUS', data: '2GB', image: '${_imagePath}country.png'),
        Destination(name: 'Japan', data: '3GB', image: '${_imagePath}japan.png'),
      ],
      countries: [
        Country(name: 'United Kingdom', flag: '${_flagPath}united_kingdom.svg'),
        Country(name: 'Argentina', flag: '${_flagPath}argentina.svg'),
        Country(name: 'Japan', flag: '${_flagPath}japan.svg'),
        Country(name: 'Brazil', flag: '${_flagPath}brazil.svg'),
      ],
    ),
    FilterData(
      destinations: [
        Destination(name: 'Germany', data: '3GB', image: '${_imagePath}germany.png'),
        Destination(name: 'France', data: '2.5GB', image: '${_imagePath}france.png'),
        Destination(name: 'Spain', data: '3.5GB', image: '${_imagePath}spain.png'),
      ],
      countries: _europeanCountries,
    ),
    FilterData(
      destinations: [
        Destination(name: 'USA', data: '5GB', image: '${_imagePath}usa.png'),
        Destination(name: 'Canada', data: '4GB', image: '${_imagePath}canada.png'),
        Destination(name: 'Mexico', data: '3.5GB', image: '${_imagePath}mexico.png'),
      ],
      countries: _americasCountries,
    ),
  ];

  // Global plans with shared properties
  static final List<PlanModel> globalPlans = [
    _buildPlan(
      provider: 'Airtel',
      country: 'America',
      image: AppAssets.item1,
      color: AppColors.esimCard,
    ),
    _buildPlan(
      provider: 'T.Mobile',
      country: 'Bahrain',
      image: AppAssets.item2,
      color: const Color(0xFFD6F2E5),
    ),
    _buildPlan(
      provider: 'Telstra',
      country: 'USA',
      image: AppAssets.item3,
      color: const Color(0xFFF9E1D9),
    ),
    _buildPlan(
      provider: 'Vodafone',
      country: 'Romania',
      image: AppAssets.item4,
      color: const Color(0xFFE5D8F0),
    ),
    _buildPlan(
      provider: 'opts',
      country: 'America',
      image: AppAssets.item5,
      color: const Color(0xFFF7F3E6),
    ),
  ];

  // Helper method for plan creation
  static PlanModel _buildPlan({
    required String provider,
    required String country,
    required String image,
    required Color color,
  }) {
    return PlanModel(
      provider: provider,
      country: country,
      dataInfo: '3GB/60min',
      validity: 'Valid for 24 Days',
      price: r'$53.3',
      color: color,
      image: image,
    );
  }
}