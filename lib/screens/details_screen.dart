import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/weather_utils.dart';
import '../data/models/weather_model.dart';
import '../providers/weather_provider.dart';
import '../widgets/neomorphic_card.dart';
import '../widgets/weather_icon_widget.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(builder: (ctx, p, _) {
      final w = p.weather;
      final f = p.forecast;
      if (p.isLoading) {
        return const Scaffold(
          backgroundColor: AppColors.background,
          body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
        );
      }
      if (w == null) {
        return const Scaffold(
          backgroundColor: AppColors.background,
          body: Center(child: Text('No data', style: TextStyle(color: AppColors.onSurfaceVariant))),
        );
      }
      return Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Header
              Row(children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('SilkWeather',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary, letterSpacing: 1.2)),
                  Text('${w.cityName} • Details',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                ]),
              ]),
              const SizedBox(height: 20),

              // Condition banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: WeatherUtils.getGradientColors(w.weatherCode),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: WeatherUtils.getGradientColors(w.weatherCode)[0].withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(children: [
                  WeatherIconWidget(weatherCode: w.weatherCode, size: 50, animated: false),
                  const SizedBox(width: 16),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('${w.temperature.round()}°',
                        style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w300, color: Colors.white, height: 1)),
                    Text(w.description, style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w500)),
                    Text(w.cityName, style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.8))),
                  ]),
                ]),
              ).animate().fade(duration: 500.ms).slideY(begin: 0.05),

              const SizedBox(height: 24),

              // Daily Outlook
              const Text('Daily Outlook', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
              const SizedBox(height: 12),
              NeomorphicCard(
                padding: const EdgeInsets.all(18),
                child: Text(
                  _buildOutlookText(w),
                  style: const TextStyle(fontSize: 14, height: 1.6, color: AppColors.onSurface),
                ),
              ).animate().fade(duration: 500.ms, delay: 100.ms),

              const SizedBox(height: 20),

              // Detailed stats grid
              const Text('Weather Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.5,
                children: [
                  _DetailCard(
                    icon: Icons.water_drop,
                    label: 'Humidity',
                    value: '${w.humidity}%',
                    subtitle: w.humidity > 70 ? 'High humidity' : w.humidity > 40 ? 'Comfortable' : 'Dry',
                    color: const Color(0xFF60a5fa),
                  ),
                  _DetailCard(
                    icon: Icons.air,
                    label: 'Wind',
                    value: '${w.windSpeed.round()} km/h',
                    subtitle: WeatherUtils.formatWindDirection(w.windDirection),
                    color: const Color(0xFF34d399),
                  ),
                  _DetailCard(
                    icon: Icons.wb_sunny,
                    label: 'UV Index',
                    value: w.uvIndex.toStringAsFixed(1),
                    subtitle: WeatherUtils.getUVLevel(w.uvIndex),
                    color: WeatherUtils.getUVColor(w.uvIndex),
                  ),
                  _DetailCard(
                    icon: Icons.compress,
                    label: 'Pressure',
                    value: '${w.pressure.round()}',
                    subtitle: 'hPa',
                    color: AppColors.tertiary,
                  ),
                  _DetailCard(
                    icon: Icons.visibility,
                    label: 'Visibility',
                    value: WeatherUtils.formatVisibility(w.visibility),
                    subtitle: w.visibility >= 10000 ? 'Excellent' : w.visibility >= 5000 ? 'Good' : 'Poor',
                    color: const Color(0xFFf59e0b),
                  ),
                  _DetailCard(
                    icon: Icons.thermostat,
                    label: 'Feels Like',
                    value: '${w.feelsLike.round()}°',
                    subtitle: w.feelsLike < w.temperature - 2 ? 'Colder than actual' : 'Similar to actual',
                    color: AppColors.primary,
                  ),
                ],
              ).animate().fade(duration: 600.ms, delay: 200.ms),

              const SizedBox(height: 20),

              // Sunrise / Sunset
              const Text('Sun Schedule', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
              const SizedBox(height: 12),
              NeomorphicCard(
                padding: const EdgeInsets.all(20),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  _SunItem(
                    icon: Icons.wb_twilight,
                    label: 'Sunrise',
                    time: DateFormat('HH:mm').format(w.sunrise),
                    color: const Color(0xFFf59e0b),
                  ),
                  Container(width: 1, height: 60, color: AppColors.outlineVariant),
                  _SunItem(
                    icon: Icons.nights_stay,
                    label: 'Sunset',
                    time: DateFormat('HH:mm').format(w.sunset),
                    color: const Color(0xFF6366f1),
                  ),
                ]),
              ).animate().fade(duration: 600.ms, delay: 300.ms),

              const SizedBox(height: 20),

              // Today's high / low from forecast
              if (f != null && f.daily.isNotEmpty) ...[
                const Text('Today\'s Range', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                const SizedBox(height: 12),
                NeomorphicCard(
                  padding: const EdgeInsets.all(20),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                    _RangeItem(label: 'Low', value: '${f.daily[0].tempMin.round()}°', color: const Color(0xFF60a5fa)),
                    Container(width: 1, height: 60, color: AppColors.outlineVariant),
                    _RangeItem(label: 'High', value: '${f.daily[0].tempMax.round()}°', color: const Color(0xFFf97316)),
                  ]),
                ).animate().fade(duration: 600.ms, delay: 400.ms),
              ],
            ]),
          ),
        ),
      );
    });
  }

  String _buildOutlookText(WeatherModel weather) {
    final desc = weather.description;
    final h = weather.humidity;
    final uv = weather.uvIndex;
    return '$desc conditions are expected throughout the day. '
        '${h > 70 ? 'High humidity may make it feel uncomfortable. ' : ''}'
        '${uv > 6 ? 'High UV index — sunscreen is recommended. ' : uv > 3 ? 'Moderate UV — light sun protection advised. ' : ''}'
        'Wind speed is ${weather.windSpeed.round()} km/h from the ${WeatherUtils.formatWindDirection(weather.windDirection)}.';
  }
}

class _DetailCard extends StatelessWidget {
  final IconData icon;
  final String label, value, subtitle;
  final Color color;

  const _DetailCard({required this.icon, required this.label, required this.value, required this.subtitle, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.neomorphicRaised(radius: 16),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(shape: BoxShape.circle, color: color.withValues(alpha: 0.12)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
          Text(subtitle, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500)),
        ])),
      ]),
    );
  }
}

class _SunItem extends StatelessWidget {
  final IconData icon;
  final String label, time;
  final Color color;

  const _SunItem({required this.icon, required this.label, required this.time, required this.color});

  @override
  Widget build(BuildContext context) => Column(children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(time, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
      ]);
}

class _RangeItem extends StatelessWidget {
  final String label, value;
  final Color color;

  const _RangeItem({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) => Column(children: [
        Text(value, style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: color)),
        Text(label, style: const TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant)),
      ]);
}
