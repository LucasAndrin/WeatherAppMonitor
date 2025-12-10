import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:weather_app/presentation/components/weather_component.dart';
import 'package:weather_app/presentation/components/monitor_component.dart';

class HomeScreen extends ConsumerWidget {
  final double latitude;
  final double longitude;

  const HomeScreen({
    super.key,
    required this.latitude,
    required this.longitude,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            WeatherComponent(
              latitude: latitude,
              longitude: longitude,
            ),

            const SizedBox(height: 40),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.laptop,
                  size: 28,
                ),
                SizedBox(width: 10),
                Text(
                  "Monitoramento do Notebook",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const MonitorComponent(),
          ],
        ),
      ),
    );
  }
}
