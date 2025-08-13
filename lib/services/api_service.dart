
import 'package:test_code_1/models/weather_response.dart';

abstract class ApiService {
  Future<WeatherResponseModel> getWeather(
    double lat,
    double long,
    String apiKey,
    String units
  );
}