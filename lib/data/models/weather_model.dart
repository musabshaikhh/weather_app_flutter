import '../../core/utils/weather_utils.dart';

class WeatherModel {
  final String cityName;
  final String country;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final int windDirection;
  final double pressure;
  final double visibility;
  final double uvIndex;
  final int weatherCode;
  final DateTime sunrise;
  final DateTime sunset;
  final double latitude;
  final double longitude;
  final String timezone;
  final int utcOffsetSeconds;
  final bool isDay;

  const WeatherModel({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.windDirection,
    required this.pressure,
    required this.visibility,
    required this.uvIndex,
    required this.weatherCode,
    required this.sunrise,
    required this.sunset,
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.utcOffsetSeconds,
    required this.isDay,
  });

  String get description => WeatherUtils.getDescription(weatherCode);
  String get emoji => WeatherUtils.getEmoji(weatherCode);
  DateTime get localTime =>
      DateTime.now().toUtc().add(Duration(seconds: utcOffsetSeconds));
}
