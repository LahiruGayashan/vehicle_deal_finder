import '../models/vehicle_listing_model.dart';
import 'api_client.dart';

class VehicleService {
  final ApiClient _apiClient = ApiClient();

  Future<List<VehicleListing>> fetchUnderpricedVehicles() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      VehicleListing(
        id: 1,
        model: "Toyota Axio",
        year: 2016,
        price: 5700000,
        marketPrice: 6500000,
        discount: 12.3,
        location: "Gampaha",
      ),
    ];
  }
}
