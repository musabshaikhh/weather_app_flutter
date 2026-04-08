import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/weather_utils.dart';
import '../providers/weather_provider.dart';
import '../widgets/neomorphic_card.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(builder: (ctx, p, _) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('SilkWeather',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary, letterSpacing: 1.2)),
              const SizedBox(height: 4),
              const Text('Find your city',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
              const SizedBox(height: 20),

              // Search field
              Container(
                decoration: AppTheme.neomorphicInset(radius: 16),
                child: TextField(
                  controller: _controller,
                  autofocus: false,
                  decoration: const InputDecoration(
                    hintText: 'Search city...',
                    hintStyle: TextStyle(color: AppColors.onSurfaceVariant),
                    prefixIcon: Icon(Icons.search, color: AppColors.onSurfaceVariant),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                  onChanged: (v) => p.searchCities(v),
                ),
              ),
              const SizedBox(height: 20),

              // Results or saved cities
              Expanded(
                child: _controller.text.isEmpty && p.searchResults.isEmpty
                    ? _buildSavedCities(p)
                    : _buildSearchResults(p),
              ),
            ]),
          ),
        ),
      );
    });
  }

  Widget _buildSearchResults(WeatherProvider p) {
    if (p.isSearching) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    }
    if (p.searchResults.isEmpty) {
      return const Center(
        child: Text('No results found', style: TextStyle(color: AppColors.onSurfaceVariant)),
      );
    }
    return ListView.separated(
      itemCount: p.searchResults.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (ctx, i) {
        final city = p.searchResults[i];
        final saved = p.isSaved(city);
        return NeomorphicCard(
          padding: const EdgeInsets.all(16),
          borderRadius: 16,
          onTap: () {
            p.loadWeatherForCity(city);
            _controller.clear();
            p.clearSearch();
            Navigator.of(context).pop();
          },
          child: Row(children: [
            const Icon(Icons.location_city, color: AppColors.primary, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(city.name,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.onSurface)),
                Text(city.displayName,
                    style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
              ]),
            ),
            IconButton(
              icon: Icon(
                saved ? Icons.bookmark : Icons.bookmark_border,
                color: saved ? AppColors.primary : AppColors.onSurfaceVariant,
              ),
              onPressed: () => saved ? p.removeCity(city) : p.saveCity(city),
            ),
          ]),
        ).animate().fade(duration: 300.ms, delay: Duration(milliseconds: i * 40));
      },
    );
  }

  Widget _buildSavedCities(WeatherProvider p) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (p.savedCities.isNotEmpty) ...[
        const Text('Saved Cities',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.separated(
            itemCount: p.savedCities.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (ctx, i) {
              final city = p.savedCities[i];
              return NeomorphicCard(
                padding: const EdgeInsets.all(16),
                borderRadius: 16,
                onTap: () => p.loadWeatherForCity(city),
                child: Row(children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: city.weatherCode != null
                            ? WeatherUtils.getGradientColors(city.weatherCode!)
                            : [AppColors.primary, AppColors.tertiary],
                      ),
                    ),
                    child: city.weatherCode != null
                        ? Text(WeatherUtils.getEmoji(city.weatherCode!),
                            style: const TextStyle(fontSize: 20))
                        : const Icon(Icons.location_city, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(city.name,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                      Text(city.country,
                          style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
                    ]),
                  ),
                  if (city.temperature != null)
                    Text('${city.temperature!.round()}°',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.close, size: 18, color: AppColors.onSurfaceVariant),
                    onPressed: () => p.removeCity(city),
                  ),
                ]),
              ).animate().fade(duration: 300.ms, delay: Duration(milliseconds: i * 50));
            },
          ),
        ),
      ] else ...[
        Expanded(
          child: Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.search, size: 64, color: AppColors.outlineVariant),
              const SizedBox(height: 16),
              const Text('Search for a city to get started',
                  style: TextStyle(color: AppColors.onSurfaceVariant)),
            ]),
          ),
        ),
      ],
    ]);
  }
}
