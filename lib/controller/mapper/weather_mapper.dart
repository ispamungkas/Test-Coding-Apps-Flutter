import 'package:test_code_1/models/presentation/wather_presentation.dart';
import 'package:test_code_1/models/weather_response.dart';

extension WeatherMapper on WeatherResponseModel {
  WeatherPresentationModel toWeatherPresentationModel() {
    return WeatherPresentationModel(
      status: weather?[0].main,
      lat: coord?.lat,
      long: coord?.lon,
      desc: weather?[0].description,
      temperature: main?.temp,
      time: dt,
      name: name,
      humanity: main?.humidity
    );
  }
}