import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ride_sharing_app/core/services/navigation_service.dart';
import 'package:ride_sharing_app/core/themes/app_theme.dart';
import 'package:ride_sharing_app/presentation/providers/app_provider.dart';
import 'package:ride_sharing_app/presentation/providers/auth_provider.dart';
import 'package:ride_sharing_app/presentation/providers/driver_provider.dart';
import 'package:ride_sharing_app/presentation/providers/location_provider.dart';
import 'package:ride_sharing_app/presentation/providers/ride_provider.dart';
import 'package:ride_sharing_app/presentation/router/route_generator.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the singleton instance
    final navigationService = NavigationService();
    
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => DriverProvider()),
        ChangeNotifierProvider(create: (_) => RideProvider()),
      ],
      child: MaterialApp(
        title: 'Ride Sharing App',
        theme: AppTheme.lightTheme,
        initialRoute: '/',
        onGenerateRoute: RouteGenerator.generateRoute,
        navigatorKey: navigationService.navigatorKey,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}