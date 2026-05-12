class VehicleListing {
  final int id;
  final String model;
  final int year;
  final double price;
  final double marketPrice;
  final double discount;
  final String location;

  VehicleListing({
    required this.id,
    required this.model,
    required this.year,
    required this.price,
    required this.marketPrice,
    required this.discount,
    required this.location,
  });

  factory VehicleListing.fromJson(Map<String, dynamic> json) {
    return VehicleListing(
      id: json['listing_id'],
      model: json['model'],
      year: json['year'],
      price: (json['price'] as num).toDouble(),
      marketPrice: (json['market_price'] as num).toDouble(),
      discount: (json['discount_pct'] as num).toDouble(),
      location: json['location'],
    );
  }
}