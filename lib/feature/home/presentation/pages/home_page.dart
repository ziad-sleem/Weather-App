import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/feature/home/presentation/bloc%20weather/weather_bloc.dart';
import 'package:weather_app/feature/home/presentation/widgets/my_app_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Widget _getWeatherIcon(int? code) {
    String imagePath;
    if (code == null) {
      imagePath = 'assets/cloudy.png'; // Default for unknown weather
    } else if (code >= 200 && code < 300) {
      imagePath = 'assets/storm.png';
    } else if (code >= 300 && code < 400) {
      imagePath = 'assets/rainy-day.png';
    } else if (code >= 500 && code < 600) {
      imagePath = 'assets/heavy-rain.png';
    } else if (code >= 600 && code < 700) {
      imagePath = 'assets/snow.png';
    } else if (code >= 700 && code < 800) {
      imagePath = 'assets/cloud.png';
    } else if (code == 800) {
      imagePath = 'assets/sun.png';
    } else {
      imagePath = 'assets/cloudy.png';
    }
    return Image.asset(imagePath);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: MyAppBar(),

      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.fromLTRB(40, 1.2 * kToolbarHeight, 40, 20),
        child: SizedBox(
          height: size.height,
          child: Stack(
            children: [
              Align(
                alignment: AlignmentDirectional(3, -0.3),
                child: Container(
                  height: 300,
                  width: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(-3, -0.3),
                child: Container(
                  height: 300,
                  width: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.deepPurple,
                  ),
                ),
              ),

              Align(
                alignment: AlignmentDirectional(0, -1.2),
                child: Container(
                  height: 300,
                  width: 300,

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.deepOrange,
                  ),
                ),
              ),
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Container(
                  decoration: BoxDecoration(color: Colors.transparent),
                ),
              ),
              BlocBuilder<WeatherBloc, WeatherState>(
                builder: (context, state) {
                  if (state is WeatherLoading) {
                    return Center(child: CircularProgressIndicator.adaptive());
                  } else if (state is WeatherSuccess) {
                    final info = state.weather;
                    final sunSet = info.sunset;
                    final sunrise = info.sunrise;
                    final tempMax = info.tempMax;
                    final tempMin = info.tempMin;
                    final temp = info.temperature;
                    final tempFeelsLike = info.tempFeelsLike;
                    final weatherConditions = info.weatherConditionCode;
                    final location = info.areaName;
                    final weatherDescription = info.weatherDescription;

                    return SizedBox(
                      height: size.height,
                      width: size.width,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "📍 $location",
                            style: TextStyle(color: Colors.white),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Good Morning',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          //! the information

                          // the image
                          _getWeatherIcon(weatherConditions),
                          // the temperature
                          Center(
                            child: Text(
                              "${temp?.celsius?.round()}℃",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          // the temperature feels like
                          Center(
                            child: Text(
                              "Feels Like ${tempFeelsLike?.celsius?.round()}℃", 
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          // type of weather
                          Center(
                            child: Text(
                              info.weatherMain?.toUpperCase() ?? 'UNKNOWN',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          SizedBox(height: 5),
                          Center(
                            child: Text(
                              DateFormat(
                                'EEEE dd •',
                              ).add_jm().format(DateTime.now()),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ),

                          SizedBox(height: 30),

                          // sunrise and sunset
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              // sunrise
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Image.asset('assets/sun.png', height: 60),
                                      SizedBox(width: 3),

                                      Column(
                                        children: [
                                          Text(
                                            "Sunrise",
                                            style: TextStyle(
                                              color: Colors.white60,
                                            ),
                                          ),
                                          Text(
                                            DateFormat().add_jm().format(
                                              sunrise!,
                                            ),
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              // sunsit
                              Row(
                                children: [
                                  Image.asset('assets/moon.png', height: 60),
                                  SizedBox(width: 3),

                                  Column(
                                    children: [
                                      Text(
                                        "Sunsit",
                                        style: TextStyle(color: Colors.white60),
                                      ),
                                      Text(
                                        DateFormat().add_jm().format(sunSet!),
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: Divider(color: Colors.white10),
                          ),
                          // Temp max and Temp min
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // temp max
                              Row(
                                children: [
                                  Image.asset(
                                    'assets/hot-temperature.png',
                                    height: 60,
                                  ),

                                  Column(
                                    children: [
                                      Text(
                                        "Temp Max",
                                        style: TextStyle(color: Colors.white60),
                                      ),
                                      Text(
                                        "${tempMax?.celsius?.round()}℃",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              // temp min
                              Row(
                                children: [
                                  Image.asset('assets/cold.png', height: 60),

                                  Column(
                                    children: [
                                      Text(
                                        "Temp Min",
                                        style: TextStyle(color: Colors.white60),
                                      ),
                                      Text(
                                        "${tempMin?.celsius?.round()}℃",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  } else if (state is WeatherError) {
                    return Text(state.errorMessage);
                  } else {
                    return SizedBox.shrink();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
