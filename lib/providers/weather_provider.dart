import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../data/models/weather_model.dart';
import '../data/models/forecast_model.dart';
import '../data/models/city_model.dart';
import '../data/services/weather_service.dart';
import '../data/services/location_service.dart';
import '../core/constants/app_constants.dart';

enum WeatherStatus { initial, loading, loaded, error }

class WeatherProvider extends ChangeNotifier {
  final _weatherService = WeatherService();
  final _locationService = LocationService();

  WeatherStatus _status = WeatherStatus.initial;
  WeatherModel? _weather;
  ForecastModel? _forecast;
  String? _error;
  List<CityModel> _savedCities = [];
  List<CityModel> _searchResults = [];
  bool _isSearching = false;

  WeatherStatus get status => _status;
  WeatherModel? get weather => _weather;
  ForecastModel? get forecast => _forecast;
  String? get error => _error;
  List<CityModel> get savedCities => _savedCities;
  List<CityModel> get searchResults => _searchResults;
  bool get isSearching => _isSearching;
  bool get isLoading => _status == WeatherStatus.loading;

  Future<void> initialize() async {
    await _loadSavedCities();
    await loadCurrentLocation();
  }

  Future<void> loadCurrentLocation() async {
    _status = WeatherStatus.loading;
    _error = null;
    notifyListeners();
    try {
      final pos = await _locationService.getCurrentPosition();
      double lat, lon;
      String city;
      if (pos != null) {
        lat = pos.latitude;
        lon = pos.longitude;
        city = await _weatherService.reverseGeocode(lat, lon);
      } else {
        lat = AppConstants.defaultLat;
        lon = AppConstants.defaultLon;
        city = AppConstants.defaultCity;
      }
      final (w, f) = await _weatherService.fetchWeather(lat, lon, city);
      _weather = w;
      _forecast = f;
      _status = WeatherStatus.loaded;
    } catch (e) {
      _error = 'Could not load weather data.\nPlease check your connection.';
      _status = WeatherStatus.error;
    }
    notifyListeners();
  }

  Future<void> loadWeatherForCity(CityModel city) async {
    _status = WeatherStatus.loading;
    _error = null;
    notifyListeners();
    try {
      final (w, f) = await _weatherService.fetchWeather(
        city.latitude, city.longitude, city.name,
        country: city.country,
      );
      _weather = w;
      _forecast = f;
      _status = WeatherStatus.loaded;
    } catch (e) {
      _error = 'Could not load weather for ${city.name}.';
      _status = WeatherStatus.error;
    }
    notifyListeners();
  }

  Future<void> refresh() async {
    if (_weather != null) {
      await loadWeatherForCity(CityModel(
        name: _weather!.cityName,
        country: _weather!.country,
        latitude: _weather!.latitude,
        longitude: _weather!.longitude,
      ));
    } else {
      await loadCurrentLocation();
    }
  }

  Future<void> searchCities(String query) async {
    if (query.trim().isEmpty) {
      _searchResults = [];
      _isSearching = false;
      notifyListeners();
      return;
    }
    _isSearching = true;
    notifyListeners();
    _searchResults = await _weatherService.searchCities(query);
    _isSearching = false;
    notifyListeners();
  }

  void clearSearch() {
    _searchResults = [];
    _isSearching = false;
    notifyListeners();
  }

  Future<void> saveCity(CityModel city) async {
    if (!_savedCities.any(
      (c) => c.latitude == city.latitude && c.longitude == city.longitude,
    )) {
      _savedCities.add(city);
      await _persist();
      notifyListeners();
    }
  }

  Future<void> removeCity(CityModel city) async {
    _savedCities.removeWhere(
      (c) => c.latitude == city.latitude && c.longitude == city.longitude,
    );
    await _persist();
    notifyListeners();
  }

  bool isSaved(CityModel city) => _savedCities.any(
        (c) => c.latitude == city.latitude && c.longitude == city.longitude,
      );

  Future<void> _loadSavedCities() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(AppConstants.savedCitiesKey) ?? [];
    _savedCities = list
        .map((s) => CityModel.fromJson(json.decode(s) as Map<String, dynamic>))
        .toList();
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      AppConstants.savedCitiesKey,
      _savedCities.map((c) => json.encode(c.toJson())).toList(),
    );
  }
}
