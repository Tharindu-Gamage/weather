import 'dart:convert';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart'; // Adjust path as necessary

class WeatherServices {
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';
  final String apiKey = 'a0ba5aea4294e548d260d97aa2f871c6';

  // Get weather data by city name
  Future<Weather> getWeather(String cityName) async {
    final url = Uri.parse('$baseUrl?q=$cityName&appid=$apiKey&units=metric');

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return Weather.fromJson(jsonData);
    } else {
      throw Exception('Failed to load weather data for $cityName');
    }
  }

  // Get current city name using geolocation + reverse geocoding
  Future<String> getCurrentCity() async {
    // Check and request location permission
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.always && permission != LocationPermission.whileInUse) {
        throw Exception('Location permission not granted');
      }
    }

    // Get current GPS location
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Get city name from coordinates
    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    String? city = placemarks.first.locality ?? placemarks.first.subAdministrativeArea;
    return city ?? 'Unknown';
  }
}
