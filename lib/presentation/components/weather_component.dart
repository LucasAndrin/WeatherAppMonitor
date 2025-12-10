import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/presentation/state/weather_provider.dart';

class WeatherComponent extends ConsumerWidget {
  final double latitude;
  final double longitude;

  const WeatherComponent({
    super.key,
    required this.latitude,
    required this.longitude,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherProvider((latitude, longitude)));

    return weatherAsync.when(
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
      error: (err, stack) => Center(
        child: Text(
          "Erro: $err",
          style: const TextStyle(color: Colors.red),
        ),
      ),
      data: (weather) => Column(
        children: [
          Icon(Icons.cloud, size: 100, color: Colors.blue.shade400),
          const SizedBox(height: 20),

          Text(
            "${weather.temperature}°C",
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          Card(
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.air),
              title: const Text("Velocidade do vento"),
              trailing: Text("${weather.windSpeed} m/s"),
            ),
          ),
        ],
      ),
    );
  }
}
