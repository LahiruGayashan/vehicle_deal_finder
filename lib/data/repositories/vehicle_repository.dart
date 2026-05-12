import '../models/vehicle_listing_model.dart';
import '../services/vehicle_service.dart';

class VehicleRepository {
  final VehicleService _service = VehicleService();

  Future<List<VehicleListing>> getUnderpricedVehicles() {
    return _service.fetchUnderpricedVehicles();
  }
}