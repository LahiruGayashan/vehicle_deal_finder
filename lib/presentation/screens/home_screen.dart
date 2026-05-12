import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/vehicle_provider.dart';
import '../widgets/vehicle_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehiclesAsync = ref.watch(underpricedVehiclesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Best Vehicle Deals'),
      ),
      body: vehiclesAsync.when(
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Text('Error: $error'),
        ),
        data: (vehicles) => ListView.builder(
          itemCount: vehicles.length,
          itemBuilder: (context, index) {
            final v = vehicles[index];

            return GestureDetector(
              onTap: () {
                // ✅ Navigate to detail screen with vehicle object
                context.go(
                  '/vehicle-detail',
                  extra: v,
                );
              },
              child: VehicleCard(
                model: v.model,
                year: v.year,
                price: v.price,
                marketPrice: v.marketPrice,
                discount: v.discount,
                location: v.location,
              ),
            );
          },
        ),
      ),
    );
  }
}
