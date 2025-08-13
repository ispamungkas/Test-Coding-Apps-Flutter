
import 'dart:convert';

import 'package:test_code_1/models/weather_response.dart';
import 'package:test_code_1/services/api_service.dart';
import 'package:test_code_1/utils/constant.dart';

import 'package:http/http.dart' as http;

class ApiServiceImpl implements ApiService{
  static final ApiServiceImpl _instance = ApiServiceImpl._internal();

  ApiServiceImpl._internal();

  factory ApiServiceImpl() {
    return _instance;
  }

  @override
  Future<WeatherResponseModel> getWeather(double lat, double long, String apiKey, String units) async {
    final params = {
      "lat": lat.toString(),
      "lon": long.toString(),
      "appid": apiKey,
      "units": units
    };

    try {
      final uri = Uri.https(BASE_URL, "/data/2.5/weather", params);
      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return WeatherResponseModel.fromJson(body);

        // Sampling code erorr
      } else if (response.statusCode == 401) {
        throw Exception('API Key tidak valid');
      } else {
        throw Exception(
            'Terjadi kesalahan pada server: ${response.statusCode}');
      }
    } catch (e) {
      rethrow; 
    }
    }
}