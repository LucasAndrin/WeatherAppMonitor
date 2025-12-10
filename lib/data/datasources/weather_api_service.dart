import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/core/constants/api_endpoints.dart';
import 'package:weather_app/data/models/weather_model.dart';

class WeatherApiService {
  Future<WeatherModel> getWeather({
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.parse(
      "${ApiEndpoints.apiOpenMeteoUrl}?latitude=$latitude&longitude=$longitude&current_weather=true",
    );

    print("${ApiEndpoints.apiOpenMeteoUrl}?latitude=$latitude&longitude=$longitude&current_weather=true");

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception("Erro ao buscar dados do clima");
    }

    final jsonData = jsonDecode(response.body);
    return WeatherModel.fromJson(jsonData);
  }
}
