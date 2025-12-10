import 'package:weather_app/data/datasources/weather_api_service.dart';
import 'package:weather_app/data/models/weather_model.dart';

class WeatherRepository {
  final WeatherApiService apiService;

  WeatherRepository(this.apiService);

  Future<WeatherModel> fetchWeather(double lat, double lon) {
    return apiService.getWeather(latitude: lat, longitude: lon);
  }
}
