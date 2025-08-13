import 'package:get/instance_manager.dart';
import 'package:test_code_1/controller/mapper/weather_mapper.dart';
import 'package:test_code_1/presentation/home/home_state.dart';
import 'package:test_code_1/services/api_service.dart';
import 'package:test_code_1/services/api_service_impl.dart';
import 'package:test_code_1/utils/constant.dart';

class WeatherController {
  static final WeatherController _instance = WeatherController._internal();

  WeatherController._internal();

  factory WeatherController() {
    return _instance;
  }

  final HomeState homeState = Get.put(HomeState());
  ApiService apiService = ApiServiceImpl();

  Future<void> getWeather(
    double lat,
    double long,
  ) async {
    homeState.isLoading.value = true;

    try {
        var result = await apiService.getWeather(
          lat, long, API_KEY, "metric"
        );
        // Update on state
        homeState.datas.value = WeatherMapper(result).toWeatherPresentationModel();
        homeState.isLoading.value = true;
      } catch (e) {
        homeState.statusError.value = true;
        homeState.isLoading.value = false;
        homeState.errorMessage.value = e.toString();
      }
  }
}