import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../models/city_model.dart';
import '../../core/constants/app_constants.dart';

class WeatherService {
  static const Map<String, String> _headers = {
    'User-Agent': 'SilkWeather/1.0',
    'Accept': 'application/json',
  };

  Future<String> reverseGeocode(double lat, double lon) async {
    try {
      final url = Uri.parse(
        '${AppConstants.nominatimBaseUrl}/reverse?format=json&lat=$lat&lon=$lon',
      );
      final res = await http
          .get(url, headers: _headers)
          .timeout(const Duration(seconds: 10));
      if (res.statusCode == 200) {
        final data = json.decode(res.body) as Map<String, dynamic>;
        final addr = data['address'] as Map<String, dynamic>? ?? {};
        return (addr['city'] ??
            addr['town'] ??
            addr['village'] ??
            addr['municipality'] ??
            'Your Location') as String;
      }
    } catch (_) {}
    return 'Your Location';
  }

  Future<(WeatherModel, ForecastModel)> fetchWeather(
    double lat,
    double lon,
    String cityName, {
    String country = '',
  }) async {
    final url = Uri.parse(
      '${AppConstants.weatherBaseUrl}/forecast'
      '?latitude=$lat&longitude=$lon'
      '&current=${AppConstants.currentWeatherParams}'
      '&hourly=${AppConstants.hourlyParams}'
      '&daily=${AppConstants.dailyParams}'
      '&timezone=auto&forecast_days=7&wind_speed_unit=kmh',
    );

    final res = await http
        .get(url, headers: _headers)
        .timeout(const Duration(seconds: 15));

    if (res.statusCode != 200) {
      throw Exception('API error: ${res.statusCode}');
    }

    final raw = json.decode(res.body) as Map<String, dynamic>;
    final current = raw['current'] as Map<String, dynamic>;
    final hourlyData = raw['hourly'] as Map<String, dynamic>;
    final dailyData = raw['daily'] as Map<String, dynamic>;
    final utcOffset = (raw['utc_offset_seconds'] as num? ?? 0).toInt();

    final dSunrise = dailyData['sunrise'] as List<dynamic>;
    final dSunset = dailyData['sunset'] as List<dynamic>;

    final weather = WeatherModel(
      cityName: cityName,
      country: country,
      temperature: (current['temperature_2m'] as num).toDouble(),
      feelsLike: (current['apparent_temperature'] as num).toDouble(),
      humidity: (current['relative_humidity_2m'] as num).toInt(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      windDirection: (current['wind_direction_10m'] as num).toInt(),
      pressure: (current['surface_pressure'] as num).toDouble(),
      visibility: (current['visibility'] as num).toDouble(),
      uvIndex: (current['uv_index'] as num? ?? 0).toDouble(),
      weatherCode: (current['weather_code'] as num).toInt(),
      sunrise: DateTime.parse(dSunrise[0] as String),
      sunset: DateTime.parse(dSunset[0] as String),
      latitude: lat,
      longitude: lon,
      timezone: raw['timezone'] as String? ?? 'UTC',
      utcOffsetSeconds: utcOffset,
      isDay: (current['is_day'] as num? ?? 1).toInt() == 1,
    );

    // Hourly (next 24 visible hours)
    final hTimes = hourlyData['time'] as List<dynamic>;
    final hTemps = hourlyData['temperature_2m'] as List<dynamic>;
    final hCodes = hourlyData['weather_code'] as List<dynamic>;
    final hPrecip = hourlyData['precipitation_probability'] as List<dynamic>;
    final now = DateTime.now().toUtc().add(Duration(seconds: utcOffset));
    final List<HourlyForecast> hourly = [];
    for (int i = 0; i < hTimes.length && hourly.length < 25; i++) {
      final t = DateTime.parse(hTimes[i] as String);
      if (t.isAfter(now.subtract(const Duration(minutes: 30)))) {
        hourly.add(HourlyForecast(
          time: t,
          temperature: (hTemps[i] as num).toDouble(),
          weatherCode: (hCodes[i] as num).toInt(),
          precipitationProbability: (hPrecip[i] as num? ?? 0).toInt(),
        ));
      }
    }

    // Daily
    final dTimes = dailyData['time'] as List<dynamic>;
    final dMax = dailyData['temperature_2m_max'] as List<dynamic>;
    final dMin = dailyData['temperature_2m_min'] as List<dynamic>;
    final dCodes = dailyData['weather_code'] as List<dynamic>;
    final dPrecip = dailyData['precipitation_probability_max'] as List<dynamic>;
    final dUv = dailyData['uv_index_max'] as List<dynamic>;
    final List<DailyForecast> daily = [];
    for (int i = 0; i < dTimes.length; i++) {
      daily.add(DailyForecast(
        date: DateTime.parse(dTimes[i] as String),
        tempMax: (dMax[i] as num).toDouble(),
        tempMin: (dMin[i] as num).toDouble(),
        weatherCode: (dCodes[i] as num).toInt(),
        precipitationProbability: (dPrecip[i] as num? ?? 0).toInt(),
        uvIndexMax: (dUv[i] as num? ?? 0).toDouble(),
        sunrise: DateTime.parse(dSunrise[i] as String),
        sunset: DateTime.parse(dSunset[i] as String),
      ));
    }

    return (weather, ForecastModel(hourly: hourly, daily: daily));
  }

  Future<List<CityModel>> searchCities(String query) async {
    if (query.trim().isEmpty) return [];
    final url = Uri.parse(
      '${AppConstants.geocodingBaseUrl}/search'
      '?name=${Uri.encodeComponent(query)}&count=10&language=en&format=json',
    );
    try {
      final res = await http
          .get(url, headers: _headers)
          .timeout(const Duration(seconds: 10));
      if (res.statusCode != 200) return [];
      final data = json.decode(res.body) as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>? ?? [];
      return results.map((r) {
        final m = r as Map<String, dynamic>;
        return CityModel(
          name: m['name'] as String,
          country: m['country'] as String? ?? '',
          admin1: m['admin1'] as String?,
          latitude: (m['latitude'] as num).toDouble(),
          longitude: (m['longitude'] as num).toDouble(),
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }
}
