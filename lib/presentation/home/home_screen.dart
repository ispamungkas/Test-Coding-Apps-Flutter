import 'dart:async';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:location/location.dart';
import 'package:test_code_1/controller/weather_controller.dart';
import 'package:test_code_1/presentation/home/home_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Getting location instance
  final location = Location();

  // Controller
  final WeatherController weatherController = Get.put(WeatherController());
  final HomeState homeState = Get.put(HomeState());

  // Aynchronous function to getting User Location
  Future<void> getLocation() async {
    final current_location = await location.getLocation();
    final latitute = current_location.latitude;
    final longitute = current_location.longitude;
    weatherController.getWeather(latitute ?? 0, longitute ?? 0);
  }

  // Listen service location
  Stream<bool> gettingStreamServiceLocation(Location location) async* {
    while (true) {
      bool service_is_enable = await location.serviceEnabled();
      yield service_is_enable;
      await Future.delayed(Duration(seconds: 5));
    }
  }

  @override
  Widget build(BuildContext context) {
    // listener service
    gettingStreamServiceLocation(location).listen((event) async {
      if (!event) {
        var response = await location.requestService();
        if (!response) {
          return;
        } else {
          getLocation();
        }
      } else {
        getLocation();
      }
    });

    homeState.statusError.listen((value) {
      if (value) {
        Future.delayed(const Duration(milliseconds: 500), () {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.error,
            animType: AnimType.topSlide,
            title: 'Error',
            titleTextStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            descTextStyle: TextStyle(fontSize: 14),
            desc: homeState.errorMessage.value,
            buttonsTextStyle: TextStyle(fontSize: 14),
            btnOkOnPress: () {
              homeState.statusError.value = false;
            },
          ).show();
        });
      }
    });

    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            // Background
            Positioned.fill(
              child: Image.asset(
                "assets/images/background.png",
                fit: BoxFit.cover,
              ),
            ),

            // Adding vactor home
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Image.asset('assets/images/vector_home.png', width: 300),
            ),

            // Adding lat & long
            Obx(() {
              final lat = homeState.datas.value.lat;
              final long = homeState.datas.value.long;
              return Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Card(
                        color: Colors.blueAccent.withAlpha(150),
                        child: Container(
                          width: 300,
                          height: 50,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Latitute ${lat ?? 0}",
                                  style: TextStyle(color: Colors.white),
                                ),
                                Text(
                                  "Longitute ${long ?? 0}",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            // State listener
            Obx(() {
              final name = homeState.datas.value.name;
              final status = homeState.datas.value.status;
              final temperature = homeState.datas.value.temperature?.toInt();
              final humanity = homeState.datas.value.humanity;

              return SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  child: Container(
                    margin: EdgeInsets.only(top: 50),
                    child: Column(
                      children: [
                        Text(
                          name ?? "Lokasi terkini",
                          style: TextStyle(fontSize: 30, color: Colors.white),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            switch (status) {
                              "Rain" => Image.asset(
                                "assets/images/vector_cloud_middle_rain.png",
                                width: 100,
                              ),
                              "Clouds" => Image.asset(
                                "assets/images/vector_cloud_wind.png",
                                width: 100,
                              ),
                              _ => Image.asset(
                                "assets/images/vector_cloud_wind.png",
                                width: 100,
                              ),
                            },
                            SizedBox(width: 10),
                            Text(
                              "${temperature ?? 0}°C",
                              style: TextStyle(
                                fontSize: 100,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          status ?? "Tidak terprediksi",
                          style: TextStyle(fontSize: 24, color: Colors.white54),
                        ),
                        Text(
                          "Humanity: ${humanity ?? 0}%",
                          style: TextStyle(fontSize: 24, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
