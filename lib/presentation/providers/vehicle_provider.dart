import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/vehicle_listing_model.dart';
import '../../data/repositories/vehicle_repository.dart';
import '../../presentation/providers/filter_provider.dart';

final vehicleRepositoryProvider = Provider((ref) {
  return VehicleRepository();
});

final underpricedVehiclesProvider =
    FutureProvider<List<VehicleListing>>((ref) {
  final repo = ref.read(vehicleRepositoryProvider);
  return repo.getUnderpricedVehicles();
});

final filteredVehiclesProvider =
    Provider<AsyncValue<List<VehicleListing>>>((ref) {
  final vehiclesAsync = ref.watch(underpricedVehiclesProvider);
  final filter = ref.watch(filterProvider);

  return vehiclesAsync.whenData((vehicles) {
    return vehicles.where((v) {
      final matchesModel = filter.model == null ||
          v.model.toLowerCase().contains(filter.model!.toLowerCase());

      final matchesDiscount = filter.minDiscount == null ||
          v.discount >= filter.minDiscount!;

      final matchesLocation = filter.location == null ||
          v.location.toLowerCase().contains(filter.location!.toLowerCase());

      return matchesModel && matchesDiscount && matchesLocation;
    }).toList();
  });
});