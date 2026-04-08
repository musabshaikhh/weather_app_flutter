import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/weather_utils.dart';
import '../data/models/forecast_model.dart';

class DailyForecastTile extends StatelessWidget {
  final DailyForecast forecast;
  final bool isToday;

  const DailyForecastTile({super.key, required this.forecast, this.isToday = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              isToday ? 'Today' : DateFormat('EEE').format(forecast.date),
              style: TextStyle(
                fontSize: 14,
                fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                color: isToday ? AppColors.primary : AppColors.onSurface,
              ),
            ),
          ),
          Row(children: [
            Icon(Icons.water_drop_outlined, size: 13, color: const Color(0xFF60a5fa)),
            const SizedBox(width: 2),
            Text(
              '${forecast.precipitationProbability}%',
              style: const TextStyle(fontSize: 12, color: Color(0xFF60a5fa)),
            ),
          ]),
          const Spacer(),
          Text(WeatherUtils.getEmoji(forecast.weatherCode),
              style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 12),
          SizedBox(
            width: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '${forecast.tempMin.round()}°',
                  style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 6),
                Container(
                  height: 4,
                  width: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    gradient: const LinearGradient(
                        colors: [Color(0xFF60a5fa), Color(0xFFf97316)]),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${forecast.tempMax.round()}°',
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onSurface),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
