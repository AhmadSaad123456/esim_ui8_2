import 'dart:ui';

class PlanModel {
  final String provider;
  final String country;
  final String dataInfo;
  final String validity;
  final String price;
  final Color color;
  final String image;

  const PlanModel({
    required this.provider,
    required this.country,
    required this.dataInfo,
    required this.validity,
    required this.price,
    required this.color,
    required this.image,
  });

  // Add equality and hashcode
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is PlanModel &&
              runtimeType == other.runtimeType &&
              provider == other.provider &&
              country == other.country &&
              dataInfo == other.dataInfo &&
              validity == other.validity &&
              price == other.price &&
              color == other.color &&
              image == other.image;

  @override
  int get hashCode =>
      provider.hashCode ^
      country.hashCode ^
      dataInfo.hashCode ^
      validity.hashCode ^
      price.hashCode ^
      color.hashCode ^
      image.hashCode;
}