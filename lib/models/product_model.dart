class Product {
  final String networkLogo;
  final String networkName;
  final String planDetails;
  final String validity;
  final String country;
  final String price;

  const Product({
    required this.networkLogo,
    required this.networkName,
    required this.planDetails,
    required this.validity,
    required this.country,
    required this.price,
  });

  // Add copyWith for potential updates
  Product copyWith({
    String? networkLogo,
    String? networkName,
    String? planDetails,
    String? validity,
    String? country,
    String? price,
  }) {
    return Product(
      networkLogo: networkLogo ?? this.networkLogo,
      networkName: networkName ?? this.networkName,
      planDetails: planDetails ?? this.planDetails,
      validity: validity ?? this.validity,
      country: country ?? this.country,
      price: price ?? this.price,
    );
  }
}