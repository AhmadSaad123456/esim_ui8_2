import 'filter_data_model.dart';
import 'destination_model.dart';
import 'country_model.dart';
import 'plan_model.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';
import '../constants/app_strings.dart';

class DummyData {
  static const String _imagePath = 'assets/images/';
  static const String _flagPath = '${_imagePath}flags/';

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

  static final List<PlanModel> globalPlans = [
    _buildPlan(
      provider: AppStrings.networkAirtel,
      country: AppStrings.countryAmerica,
      image: AppAssets.item1,
    ),
    _buildPlan(
      provider: AppStrings.networkTMobile,
      country: AppStrings.countryBahrain,
      image: AppAssets.item2,
    ),
    _buildPlan(
      provider: AppStrings.networkTelstra,
      country: AppStrings.countryUSA,
      image: AppAssets.item3,
    ),
    _buildPlan(
      provider: AppStrings.networkVodafone,
      country: AppStrings.countryRomania,
      image: AppAssets.item4,
    ),
    _buildPlan(
      provider: AppStrings.networkOpts,
      country: AppStrings.countryAmerica,
      image: AppAssets.item5,
    ),
  ];

  static PlanModel _buildPlan({
    required String provider,
    required String country,
    required String image,
  }) {
    return PlanModel(
      provider: provider,
      country: country,
      dataInfo: AppStrings.plan3GB60min,
      validity: AppStrings.validity,
      price: AppStrings.price53_3,
      image: image,
    );
  }
}