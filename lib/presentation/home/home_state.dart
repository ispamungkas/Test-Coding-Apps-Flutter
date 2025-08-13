import 'package:get/get.dart';
import 'package:test_code_1/models/presentation/wather_presentation.dart';

class HomeState extends GetXState{
  var datas = WeatherPresentationModel().obs;
  var isLoading = false.obs;
  var statusError = false.obs;
  var errorMessage = ''.obs;
}