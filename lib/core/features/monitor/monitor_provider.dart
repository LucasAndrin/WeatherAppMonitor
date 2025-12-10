import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/core/constants/api_endpoints.dart';

final monitorProvider = StreamProvider.autoDispose<Map<String, dynamic>>((ref) {
  // Atualiza a cada 2 segundos
  return Stream.periodic(const Duration(seconds: 2)).asyncMap((_) async {
    final res = await http.get(Uri.parse(ApiEndpoints.apiMonitorUrl));

    if (res.statusCode != 200) {
      throw Exception("Falha ao buscar dados do servidor.");
    }

    return jsonDecode(res.body) as Map<String, dynamic>;
  });
});
