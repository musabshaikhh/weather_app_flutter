import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/weather_utils.dart';
import '../providers/weather_provider.dart';


import '../widgets/weather_icon_widget.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(builder: (ctx, p, _) {
      final f = p.forecast;
      final w = p.weather;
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
                  Text(w != null ? '${w.cityName} • Forecast' : 'Forecast',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                ]),
              ]),
              const SizedBox(height: 24),

              if (p.isLoading)
                const Center(child: Padding(
                  padding: EdgeInsets.all(40),
                  child: CircularProgressIndicator(color: AppColors.primary),
                ))
              else if (f == null)
                const Center(child: Text('No forecast data', style: TextStyle(color: AppColors.onSurfaceVariant)))
              else ...[
                // Hourly chart-style display
                const Text('Hourly Temperature',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                const SizedBox(height: 12),
                Container(
                  height: 160,
                  padding: const EdgeInsets.all(16),
                  decoration: AppTheme.neomorphicRaised(radius: 20),
                  child: f.hourly.isEmpty
                      ? const Center(child: Text('No data'))
                      : _HourlyChart(hourly: f.hourly.take(24).toList()),
                ).animate().fade(duration: 500.ms),

                const SizedBox(height: 24),

                // 7 Day forecast detail
                const Text('7-Day Forecast',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                const SizedBox(height: 12),
                ...List.generate(f.daily.length, (i) {
                  final d = f.daily[i];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: AppTheme.neomorphicRaised(radius: 18),
                      child: Row(children: [
                        SizedBox(
                          width: 80,
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(
                              i == 0 ? 'Today' : DateFormat('EEE').format(d.date),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: i == 0 ? AppColors.primary : AppColors.onSurface,
                              ),
                            ),
                            Text(DateFormat('MMM d').format(d.date),
                                style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                          ]),
                        ),
                        SmallWeatherIcon(weatherCode: d.weatherCode, size: 28),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(WeatherUtils.getDescription(d.weatherCode),
                              style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
                        ),
                        Row(children: [
                          const Icon(Icons.water_drop_outlined, size: 13, color: Color(0xFF60a5fa)),
                          Text('${d.precipitationProbability}%',
                              style: const TextStyle(fontSize: 11, color: Color(0xFF60a5fa))),
                        ]),
                        const SizedBox(width: 12),
                        Text('${d.tempMin.round()}°',
                            style: const TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant, fontWeight: FontWeight.w500)),
                        const SizedBox(width: 6),
                        Text('${d.tempMax.round()}°',
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                      ]),
                    ).animate().fade(duration: 400.ms, delay: Duration(milliseconds: i * 60)),
                  );
                }),
              ],
            ]),
          ),
        ),
      );
    });
  }
}

class _HourlyChart extends StatelessWidget {
  final List hourly;
  const _HourlyChart({required this.hourly});

  @override
  Widget build(BuildContext context) {
    if (hourly.isEmpty) return const SizedBox.shrink();
    final temps = hourly.map((h) => h.temperature as double).toList();
    final minT = temps.reduce((a, b) => a < b ? a : b);
    final maxT = temps.reduce((a, b) => a > b ? a : b);
    final range = (maxT - minT).clamp(1.0, double.infinity);

    return LayoutBuilder(builder: (ctx, constraints) {
      final w = constraints.maxWidth;
      final h = constraints.maxHeight - 30;
      final itemW = w / hourly.length;
      return Stack(children: [
        // Grid lines
        ...List.generate(3, (i) => Positioned(
          top: (h / 2) * i,
          left: 0,
          right: 0,
          child: Divider(height: 1, color: AppColors.outlineVariant.withValues(alpha: 0.5)),
        )),
        // Temperature line + dots
        CustomPaint(
          size: Size(w, h),
          painter: _LinePainter(temps: temps, minT: minT, range: range, width: w, height: h),
        ),
        // Time labels
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(hourly.length, (i) {
            if (i % 4 != 0) return SizedBox(width: itemW);
            return SizedBox(
              width: itemW * 4,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  DateFormat('HH:mm').format(hourly[i].time as DateTime),
                  style: const TextStyle(fontSize: 9, color: AppColors.onSurfaceVariant),
                ),
              ),
            );
          }),
        ),
      ]);
    });
  }
}

class _LinePainter extends CustomPainter {
  final List<double> temps;
  final double minT, range, width, height;

  const _LinePainter({required this.temps, required this.minT, required this.range, required this.width, required this.height});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final dotPaint = Paint()..color = AppColors.primary..style = PaintingStyle.fill;

    final points = List.generate(temps.length, (i) {
      final x = (i / (temps.length - 1)) * width;
      final y = height - ((temps[i] - minT) / range) * height * 0.8 - height * 0.1;
      return Offset(x, y);
    });

    final path = Path()..moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      final cp1 = Offset((points[i - 1].dx + points[i].dx) / 2, points[i - 1].dy);
      final cp2 = Offset((points[i - 1].dx + points[i].dx) / 2, points[i].dy);
      path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, points[i].dx, points[i].dy);
    }

    // Gradient fill
    final fillPath = Path.from(path)
      ..lineTo(points.last.dx, height)
      ..lineTo(points.first.dx, height)
      ..close();
    canvas.drawPath(fillPath, Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.primary.withValues(alpha: 0.2), AppColors.primary.withValues(alpha: 0)],
      ).createShader(Rect.fromLTWH(0, 0, width, height)));

    canvas.drawPath(path, paint);
    for (final p in points) {
      canvas.drawCircle(p, 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
