import 'package:go_router/go_router.dart';

import '../presentation/screens/splash_screen.dart';
import '../presentation/screens/login_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/vehicle_detail_screen.dart';
import '../data/models/vehicle_listing_model.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),

    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),

    // ✅ Vehicle Detail Route (IMPORTANT)
    GoRoute(
      path: '/vehicle-detail',
      builder: (context, state) {
        final vehicle = state.extra as VehicleListing;
        return VehicleDetailScreen(vehicle: vehicle);
      },
    ),
  ],
);
