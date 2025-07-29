import 'destination_model.dart';
import 'country_model.dart';

class FilterData {
  final List<Destination> destinations;
  final List<Country> countries;

  const FilterData({
    required this.destinations,
    required this.countries,
  });

  // Add copyWith for potential state updates
  FilterData copyWith({
    List<Destination>? destinations,
    List<Country>? countries,
  }) {
    return FilterData(
      destinations: destinations ?? this.destinations,
      countries: countries ?? this.countries,
    );
  }
}