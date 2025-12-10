import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/data/datasources/weather_api_service.dart';
import 'package:weather_app/data/repositories/weather_repository.dart';
import 'package:weather_app/data/models/weather_model.dart';

final weatherApiServiceProvider = Provider((ref) => WeatherApiService());

final weatherRepositoryProvider = Provider(
  (ref) => WeatherRepository(ref.read(weatherApiServiceProvider)),
);

final weatherProvider = FutureProvider.family<WeatherModel, (double lat, double lon)>(
  (ref, coords) async {
    final repository = ref.read(weatherRepositoryProvider);
    return repository.fetchWeather(
      coords.$1,
      coords.$2,
    );
  },
);
