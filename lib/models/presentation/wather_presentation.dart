
class WeatherPresentationModel {
  String? status;
  String? desc;
  double? temperature;
  int? time;
  double? long;
  double? lat;
  double? wind;
  String? name;
  int? humanity;

  WeatherPresentationModel({
    this.status,
    this.lat,
    this.long,
    this.desc,
    this.temperature,
    this.time,
    this.name,
    this.humanity
  });
}