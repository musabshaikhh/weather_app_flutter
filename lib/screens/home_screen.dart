import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/weather_utils.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_icon_widget.dart';
import '../widgets/hourly_forecast_item.dart';
import '../widgets/daily_forecast_tile.dart';
import '../widgets/stat_card.dart';
import '../widgets/neomorphic_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(builder: (ctx, p, _) {
      if (p.isLoading) {
        return const Scaffold(
          backgroundColor: AppColors.background,
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(color: AppColors.primary),
                SizedBox(height: 16),
                Text('Loading weather...', style: TextStyle(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
        );
      }
      if (p.status == WeatherStatus.error) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off, size: 64, color: AppColors.outline),
                  const SizedBox(height: 16),
                  Text(p.error ?? 'Error', textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: p.refresh,
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                    child: const Text('Retry', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        );
      }
      final w = p.weather;
      final f = p.forecast;
      if (w == null) return const SizedBox.shrink();
      return Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            color: AppColors.primary,
            onRefresh: p.refresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                // Header
                Row(children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('SilkWeather',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                          letterSpacing: 1.2,
                        )),
                    Row(children: [
                      const Icon(Icons.location_on, size: 14, color: AppColors.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text('${w.cityName}${w.country.isNotEmpty ? ", ${w.country}" : ""}',
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.onSurface)),
                    ]),
                  ]),
                  const Spacer(),
                  NeomorphicCard(
                    borderRadius: 14,
                    padding: const EdgeInsets.all(10),
                    child: const Icon(Icons.refresh, color: AppColors.onSurfaceVariant, size: 20),
                    onTap: p.refresh,
                  ),
                ]),
                const SizedBox(height: 8),
                Text(DateFormat('EEEE, d MMMM').format(DateTime.now()),
                    style: const TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant)),
                const SizedBox(height: 24),

                // Main weather card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: AppTheme.neomorphicRaised(radius: 24),
                  child: Column(children: [
                    WeatherIconWidget(weatherCode: w.weatherCode, size: 80),
                    const SizedBox(height: 16),
                    Text('${w.temperature.round()}°',
                        style: const TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.w300,
                          color: AppColors.primary,
                          height: 1,
                        )),
                    const SizedBox(height: 8),
                    Text(w.description,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: AppColors.onSurface)),
                    const SizedBox(height: 4),
                    Text('Feels like ${w.feelsLike.round()}°',
                        style: const TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 24),
                    Divider(color: AppColors.outlineVariant, height: 1),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: StatCard(icon: Icons.water_drop_outlined, label: 'Humidity', value: '${w.humidity}%', iconColor: const Color(0xFF60a5fa))),
                        const SizedBox(width: 10),
                        Expanded(child: StatCard(icon: Icons.air, label: 'Wind', value: '${w.windSpeed.round()} km/h', iconColor: const Color(0xFF34d399))),
                        const SizedBox(width: 10),
                        Expanded(child: StatCard(icon: Icons.wb_sunny_outlined, label: 'UV Index', value: WeatherUtils.getUVLevel(w.uvIndex), iconColor: WeatherUtils.getUVColor(w.uvIndex))),
                        const SizedBox(width: 10),
                        Expanded(child: StatCard(icon: Icons.compress, label: 'Pressure', value: '${w.pressure.round()} hPa', iconColor: AppColors.tertiary)),
                      ],
                    ),
                  ]),
                ).animate().fade(duration: 500.ms).slideY(begin: 0.08, end: 0),

                const SizedBox(height: 24),

                // Hourly forecast
                Row(children: [
                  const Text('Today\'s Forecast',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                  const Spacer(),
                  Text('${f?.hourly.length ?? 0} hours',
                      style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
                ]),
                const SizedBox(height: 12),
                if (f != null && f.hourly.isNotEmpty)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(f.hourly.length, (i) => Padding(
                        padding: EdgeInsets.only(right: i < f.hourly.length - 1 ? 10 : 0),
                        child: HourlyForecastItem(forecast: f.hourly[i], isNow: i == 0),
                      )),
                    ),
                  ).animate().fade(duration: 600.ms).slideX(begin: 0.05, end: 0),

                const SizedBox(height: 24),

                // Daily forecast
                const Text('7-Day Forecast',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                const SizedBox(height: 12),
                if (f != null)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: AppTheme.neomorphicRaised(radius: 20),
                    child: Column(
                      children: List.generate(f.daily.length, (i) => DailyForecastTile(
                        forecast: f.daily[i],
                        isToday: i == 0,
                      )),
                    ),
                  ).animate().fade(duration: 700.ms),
              ]),
            ),
          ),
        ),
      );
    });
  }
}
