import 'package:flutter/material.dart';
import '../screens/driver/home_driver.dart';
import '../screens/driver/trip_detail_page.dart';
import '../screens/driver/trip_completed_page.dart';
import '../screens/driver/trip_history_page.dart'; // Add this import

class DriverRoutes {
  static const String home = '/driver/home';
  static const String tripDetail = '/driver/trip/detail';
  static const String tripCompleted = '/driver/trip/completed';
  static const String tripHistory = '/driver/trip/history';

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
    // Home
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeDriver(),
        );

    // Trip detail (live / in-progress trip)
      case tripDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => TripDetailPage(
            tripId: args?['tripId'] ?? 'TRIP-123',
          ),
        );

    // Completed trip page
      case tripCompleted:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => TripCompletedPage(
            tripId: args?['tripId'] ?? 'TRIP-123',
          ),
        );

    // Trip history list screen
      case tripHistory:
        return MaterialPageRoute(
          builder: (_) => const TripHistoryPage(), // Updated to actual page
        );

      default:
        return null;
    }
  }
}