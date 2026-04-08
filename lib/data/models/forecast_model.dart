class HourlyForecast {
  final DateTime time;
  final double temperature;
  final int weatherCode;
  final int precipitationProbability;

  const HourlyForecast({
    required this.time,
    required this.temperature,
    required this.weatherCode,
    required this.precipitationProbability,
  });
}

class DailyForecast {
  final DateTime date;
  final double tempMax;
  final double tempMin;
  final int weatherCode;
  final int precipitationProbability;
  final double uvIndexMax;
  final DateTime sunrise;
  final DateTime sunset;

  const DailyForecast({
    required this.date,
    required this.tempMax,
    required this.tempMin,
    required this.weatherCode,
    required this.precipitationProbability,
    required this.uvIndexMax,
    required this.sunrise,
    required this.sunset,
  });
}

class ForecastModel {
  final List<HourlyForecast> hourly;
  final List<DailyForecast> daily;

  const ForecastModel({required this.hourly, required this.daily});
}
