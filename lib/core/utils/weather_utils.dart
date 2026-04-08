import 'package:flutter/material.dart';

class WeatherInfo {
  final String emoji;
  final String description;
  final List<Color> gradientColors;
  final String? lottieUrl;

  const WeatherInfo({
    required this.emoji,
    required this.description,
    required this.gradientColors,
    this.lottieUrl,
  });
}

class WeatherUtils {
  static const String _baseUrl = 'https://raw.githubusercontent.com/HorizonChaser12/WeatherApp/main/assets';

  static const Map<int, WeatherInfo> _weatherMap = {
    0: WeatherInfo(
      emoji: '☀️',
      description: 'Clear Sky',
      gradientColors: [Color(0xFF6366f1), Color(0xFF7c3aed)],
      lottieUrl: '$_baseUrl/sunny.json',
    ),
    1: WeatherInfo(
      emoji: '🌤️',
      description: 'Mainly Clear',
      gradientColors: [Color(0xFF6366f1), Color(0xFF818cf8)],
      lottieUrl: '$_baseUrl/cloudy.json',
    ),
    2: WeatherInfo(
      emoji: '⛅',
      description: 'Partly Cloudy',
      gradientColors: [Color(0xFF818cf8), Color(0xFF9ca3af)],
      lottieUrl: '$_baseUrl/cloudy.json',
    ),
    3: WeatherInfo(
      emoji: '☁️',
      description: 'Overcast',
      gradientColors: [Color(0xFF9ca3af), Color(0xFF6b7280)],
      lottieUrl: '$_baseUrl/cloudy.json',
    ),
    45: WeatherInfo(
      emoji: '🌫️',
      description: 'Foggy',
      gradientColors: [Color(0xFFb0b8c8), Color(0xFF8a8c9a)],
      lottieUrl: '$_baseUrl/mist.json',
    ),
    48: WeatherInfo(
      emoji: '🌫️',
      description: 'Icy Fog',
      gradientColors: [Color(0xFFb0b8c8), Color(0xFF8a8c9a)],
      lottieUrl: '$_baseUrl/mist.json',
    ),
    51: WeatherInfo(
      emoji: '🌦️',
      description: 'Light Drizzle',
      gradientColors: [Color(0xFF60a5fa), Color(0xFF6366f1)],
      lottieUrl: '$_baseUrl/drizzle.json',
    ),
    53: WeatherInfo(
      emoji: '🌦️',
      description: 'Drizzle',
      gradientColors: [Color(0xFF60a5fa), Color(0xFF6366f1)],
      lottieUrl: '$_baseUrl/drizzle.json',
    ),
    55: WeatherInfo(
      emoji: '🌧️',
      description: 'Heavy Drizzle',
      gradientColors: [Color(0xFF3b82f6), Color(0xFF4338ca)],
      lottieUrl: '$_baseUrl/rainy.json',
    ),
    61: WeatherInfo(
      emoji: '🌧️',
      description: 'Light Rain',
      gradientColors: [Color(0xFF60a5fa), Color(0xFF6366f1)],
      lottieUrl: '$_baseUrl/rainy.json',
    ),
    63: WeatherInfo(
      emoji: '🌧️',
      description: 'Rain',
      gradientColors: [Color(0xFF3b82f6), Color(0xFF4338ca)],
      lottieUrl: '$_baseUrl/rainy.json',
    ),
    65: WeatherInfo(
      emoji: '🌧️',
      description: 'Heavy Rain',
      gradientColors: [Color(0xFF1d4ed8), Color(0xFF312e81)],
      lottieUrl: '$_baseUrl/rainy.json',
    ),
    71: WeatherInfo(
      emoji: '🌨️',
      description: 'Light Snow',
      gradientColors: [Color(0xFFbae6fd), Color(0xFF6366f1)],
      lottieUrl: '$_baseUrl/snowy.json',
    ),
    73: WeatherInfo(
      emoji: '🌨️',
      description: 'Snow',
      gradientColors: [Color(0xFF93c5fd), Color(0xFF6366f1)],
      lottieUrl: '$_baseUrl/snowy.json',
    ),
    75: WeatherInfo(
      emoji: '❄️',
      description: 'Heavy Snow',
      gradientColors: [Color(0xFF7dd3fc), Color(0xFF4338ca)],
      lottieUrl: '$_baseUrl/snowy.json',
    ),
    77: WeatherInfo(
      emoji: '🌨️',
      description: 'Snow Grains',
      gradientColors: [Color(0xFFbae6fd), Color(0xFF6366f1)],
      lottieUrl: '$_baseUrl/snowy.json',
    ),
    80: WeatherInfo(
      emoji: '🌧️',
      description: 'Light Showers',
      gradientColors: [Color(0xFF60a5fa), Color(0xFF6366f1)],
      lottieUrl: '$_baseUrl/rainy.json',
    ),
    81: WeatherInfo(
      emoji: '🌧️',
      description: 'Showers',
      gradientColors: [Color(0xFF3b82f6), Color(0xFF4338ca)],
      lottieUrl: '$_baseUrl/rainy.json',
    ),
    82: WeatherInfo(
      emoji: '⛈️',
      description: 'Heavy Showers',
      gradientColors: [Color(0xFF1d4ed8), Color(0xFF312e81)],
      lottieUrl: '$_baseUrl/thunderrainy.json',
    ),
    85: WeatherInfo(
      emoji: '🌨️',
      description: 'Snow Showers',
      gradientColors: [Color(0xFF93c5fd), Color(0xFF6366f1)],
      lottieUrl: '$_baseUrl/snowy.json',
    ),
    86: WeatherInfo(
      emoji: '❄️',
      description: 'Heavy Snow Showers',
      gradientColors: [Color(0xFF7dd3fc), Color(0xFF4338ca)],
      lottieUrl: '$_baseUrl/snowy.json',
    ),
    95: WeatherInfo(
      emoji: '⛈️',
      description: 'Thunderstorm',
      gradientColors: [Color(0xFF4c1d95), Color(0xFF1e1b4b)],
      lottieUrl: '$_baseUrl/thunderrainy.json',
    ),
    96: WeatherInfo(
      emoji: '⛈️',
      description: 'Thunderstorm w/ Hail',
      gradientColors: [Color(0xFF3b0764), Color(0xFF1e1b4b)],
      lottieUrl: '$_baseUrl/thunderrainy.json',
    ),
    99: WeatherInfo(
      emoji: '⛈️',
      description: 'Severe Thunderstorm',
      gradientColors: [Color(0xFF3b0764), Color(0xFF0f172a)],
      lottieUrl: '$_baseUrl/thunderrainy.json',
    ),
  };

  static WeatherInfo getInfo(int code) {
    return _weatherMap[code] ??
        const WeatherInfo(
          emoji: '🌡️',
          description: 'Unknown',
          gradientColors: [Color(0xFF6366f1), Color(0xFF7c3aed)],
        );
  }

  static String getDescription(int code) => getInfo(code).description;
  static String getEmoji(int code) => getInfo(code).emoji;
  static List<Color> getGradientColors(int code) =>
      getInfo(code).gradientColors;
  static String? getLottieUrl(int code) => getInfo(code).lottieUrl;

  static String formatTemperature(double temp) =>
      '${temp.round()}°';

  static String formatWindDirection(int degrees) {
    const directions = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];
    final index = ((degrees + 22.5) / 45).floor() % 8;
    return directions[index];
  }

  static String getUVLevel(double uv) {
    if (uv < 3) return 'Low';
    if (uv < 6) return 'Moderate';
    if (uv < 8) return 'High';
    if (uv < 11) return 'Very High';
    return 'Extreme';
  }

  static Color getUVColor(double uv) {
    if (uv < 3) return const Color(0xFF22c55e);
    if (uv < 6) return const Color(0xFFeab308);
    if (uv < 8) return const Color(0xFFf97316);
    if (uv < 11) return const Color(0xFFef4444);
    return const Color(0xFF8b5cf6);
  }

  static String formatVisibility(double meters) {
    if (meters >= 1000) {
      return '${(meters / 1000).toStringAsFixed(1)} km';
    }
    return '${meters.round()} m';
  }
}
