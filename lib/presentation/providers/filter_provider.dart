import 'package:flutter_riverpod/flutter_riverpod.dart';

class VehicleFilter {
  final String? model;
  final double? minDiscount;
  final String? location;

  const VehicleFilter({
    this.model,
    this.minDiscount,
    this.location,
  });

  VehicleFilter copyWith({
    String? model,
    double? minDiscount,
    String? location,
  }) {
    return VehicleFilter(
      model: model ?? this.model,
      minDiscount: minDiscount ?? this.minDiscount,
      location: location ?? this.location,
    );
  }

  static const empty = VehicleFilter();
}

final filterProvider =
    StateProvider<VehicleFilter>((ref) => VehicleFilter.empty);
