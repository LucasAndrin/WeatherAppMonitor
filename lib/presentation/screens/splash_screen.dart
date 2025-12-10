import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import 'package:weather_app/core/features/location/location_provider.dart';
import 'package:weather_app/presentation/screens/home_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _handled = false; // garante que navega apenas 1x

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<Position>>(
      locationProvider,
      (previous, next) {
        if (_handled) return; // evita múltiplas execuções

        next.when(
          data: (position) {
            _handled = true;
            if (!mounted) return;
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => HomeScreen(
                  latitude: position.latitude,
                  longitude: position.longitude,
                ),
              ),
            );
          },
          error: (error, _) {
            _handled = true;
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(error.toString())),
            );
          },
          loading: () {},
        );
      },
    );

    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud, size: 80, color: Colors.blue),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
