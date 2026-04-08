import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import '../core/utils/weather_utils.dart';

class WeatherIconWidget extends StatelessWidget {
  final int weatherCode;
  final double size;
  final bool animated;

  const WeatherIconWidget({
    super.key,
    required this.weatherCode,
    this.size = 80,
    this.animated = true,
  });

  @override
  Widget build(BuildContext context) {
    final emoji = WeatherUtils.getEmoji(weatherCode);
    final grad = WeatherUtils.getGradientColors(weatherCode);
    final lottieUrl = WeatherUtils.getLottieUrl(weatherCode);

    Widget icon = Container(
      width: size + 40,
      height: size + 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [
          grad[0].withValues(alpha: 0.18),
          grad[1].withValues(alpha: 0.06),
        ]),
        boxShadow: [
          BoxShadow(
            color: grad[0].withValues(alpha: 0.15),
            blurRadius: 24,
            spreadRadius: 4,
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.7),
            offset: const Offset(-4, -4),
            blurRadius: 12,
          ),
        ],
      ),
      child: Center(
        child: lottieUrl != null
            ? Lottie.network(
                lottieUrl,
                width: size * 1.5,
                height: size * 1.5,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Text(emoji, style: TextStyle(fontSize: size)),
              )
            : Text(emoji, style: TextStyle(fontSize: size)),
      ),
    );

    if (animated && lottieUrl == null) {
      // Only apply manual animation if we're using the fallback emoji
      return icon
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .scale(
            begin: const Offset(1, 1),
            end: const Offset(1.06, 1.06),
            duration: 3.seconds,
            curve: Curves.easeInOut,
          );
    }
    return icon;
  }
}

class SmallWeatherIcon extends StatelessWidget {
  final int weatherCode;
  final double size;
  const SmallWeatherIcon({super.key, required this.weatherCode, this.size = 22});

  @override
  Widget build(BuildContext context) =>
      Text(WeatherUtils.getEmoji(weatherCode), style: TextStyle(fontSize: size));
}
