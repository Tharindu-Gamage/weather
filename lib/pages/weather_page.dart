import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:weather/services/weather_services.dart';
import '../models/weather_model.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _weatherService = WeatherServices();
  Weather? _weather;

  // Get correct animation path
  String getAnimationForCondition(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return 'assets/sunny.json';
      case 'clouds':
        return 'assets/cloudy.json';
      case 'rain':
        return 'assets/rainy.json';
      case 'thunderstorm':
        return 'assets/thunder.json';

      default:
        return 'assets/cloudy.json'; // fallback animation
    }
  }

  // Fetch weather
  Future<void> _fetchWeather() async {
    try {
      String cityName = await _weatherService.getCurrentCity();
      final weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
      });
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Center(
        child: _weather == null
            ? const CircularProgressIndicator()
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _weather!.cityName,
              style: const TextStyle

                (fontSize: 28),

            ),
            Lottie.asset(
              getAnimationForCondition(_weather!.mainCondition),
              width: 200,
              height: 200,
              fit: BoxFit.fill,
            ),
            const SizedBox(height: 10),
            Text(
              '${_weather!.temperature.round()}°C',
              style: const TextStyle(
                fontSize: 40,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(

              _weather!.mainCondition,
              style: const TextStyle(fontSize: 20),

            ),
          ],
        ),
      ),
    );
  }
}
