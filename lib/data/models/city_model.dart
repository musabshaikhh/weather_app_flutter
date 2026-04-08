import 'dart:convert';

class CityModel {
  final String name;
  final String country;
  final String? admin1;
  final double latitude;
  final double longitude;
  double? temperature;
  int? weatherCode;

  CityModel({
    required this.name,
    required this.country,
    this.admin1,
    required this.latitude,
    required this.longitude,
    this.temperature,
    this.weatherCode,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
        name: json['name'] as String,
        country: json['country'] as String? ?? '',
        admin1: json['admin1'] as String?,
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        temperature: json['temperature'] != null
            ? (json['temperature'] as num).toDouble()
            : null,
        weatherCode: json['weatherCode'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'country': country,
        'admin1': admin1,
        'latitude': latitude,
        'longitude': longitude,
        'temperature': temperature,
        'weatherCode': weatherCode,
      };

  String get displayName =>
      admin1 != null ? '$name, $admin1, $country' : '$name, $country';

  String toJsonString() => json.encode(toJson());
}
