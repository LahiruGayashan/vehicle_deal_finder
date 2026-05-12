import 'package:flutter/material.dart';
import '../../data/models/vehicle_listing_model.dart';

class VehicleDetailScreen extends StatelessWidget {
  final VehicleListing vehicle;

  const VehicleDetailScreen({
    super.key,
    required this.vehicle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${vehicle.model} (${vehicle.year})'),
      ),
      body: Center(
        child: Text(vehicle.model),
      ),
    );
  }
}
