class Weather {
  final String cityName;
  final double temperature; // ✅ fix here
  final String mainCondition;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.mainCondition,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      temperature: json['main']['temp'].toDouble(), // ✅ keep as double
      mainCondition: json['weather'][0]['main'],
    );
  }
}
