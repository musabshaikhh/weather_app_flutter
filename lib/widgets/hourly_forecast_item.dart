import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/weather_utils.dart';
import '../data/models/forecast_model.dart';

class HourlyForecastItem extends StatelessWidget {
  final HourlyForecast forecast;
  final bool isNow;

  const HourlyForecastItem({super.key, required this.forecast, this.isNow = false});

  @override
  Widget build(BuildContext context) {
    final grad = WeatherUtils.getGradientColors(forecast.weatherCode);
    return Container(
      width: 68,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: isNow
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: grad,
              ),
              boxShadow: [
                BoxShadow(
                  color: grad[0].withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            )
          : AppTheme.neomorphicRaised(radius: 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isNow ? 'Now' : DateFormat('HH:mm').format(forecast.time),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isNow ? Colors.white : AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(WeatherUtils.getEmoji(forecast.weatherCode),
              style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 8),
          Text(
            '${forecast.temperature.round()}°',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isNow ? Colors.white : AppColors.onSurface,
            ),
          ),
          if (forecast.precipitationProbability > 0) ...[
            const SizedBox(height: 3),
            Text(
              '${forecast.precipitationProbability}%',
              style: TextStyle(
                fontSize: 10,
                color: isNow
                    ? Colors.white.withValues(alpha: 0.8)
                    : const Color(0xFF60a5fa),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
