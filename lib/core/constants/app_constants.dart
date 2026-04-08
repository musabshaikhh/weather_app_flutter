class AppConstants {
  static const String appName = 'SilkWeather';

  // Open-Meteo API (free, no key needed)
  static const String weatherBaseUrl = 'https://api.open-meteo.com/v1';
  static const String geocodingBaseUrl =
      'https://geocoding-api.open-meteo.com/v1';
  static const String nominatimBaseUrl =
      'https://nominatim.openstreetmap.org';

  // Open-Meteo current weather + forecast params
  static const String currentWeatherParams =
      'temperature_2m,relative_humidity_2m,apparent_temperature,'
      'weather_code,wind_speed_10m,wind_direction_10m,surface_pressure,'
      'visibility,uv_index,is_day';

  static const String hourlyParams =
      'temperature_2m,weather_code,precipitation_probability';

  static const String dailyParams =
      'temperature_2m_max,temperature_2m_min,weather_code,'
      'precipitation_probability_max,uv_index_max,sunrise,sunset';

  // Default city (fallback if location denied)
  static const String defaultCity = 'London';
  static const double defaultLat = 51.5074;
  static const double defaultLon = -0.1278;

  // SharedPreferences keys
  static const String savedCitiesKey = 'saved_cities';
  static const String lastLocationKey = 'last_location';
}
