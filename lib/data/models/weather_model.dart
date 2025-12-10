
class WeatherModel {
  final double temperature;
  final double windSpeed;

  WeatherModel({
    required this.temperature,
    required this.windSpeed,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final currentWeather = json['current_weather'];

    return WeatherModel(
      temperature: (currentWeather['temperature'] as num).toDouble(),
      windSpeed: (currentWeather['windspeed'] as num).toDouble(),
    );
  }
}
