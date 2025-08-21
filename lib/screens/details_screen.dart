import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/weather_service.dart';
import '../providers/settings_provider.dart';
import 'package:forecast_applicaton/l10n/app_localizations.dart';
class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final WeatherService _weatherService = WeatherService();
  List<Map<String, dynamic>> _forecast = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadForecast();
  }

  Future<void> _loadForecast() async {
    final city = context.read<SettingsProvider>().city;
    final settings = context.read<SettingsProvider>();
    try {
      final data = await _weatherService.fetchForecast(city, settings.locale);
      setState(() {
        _forecast = data;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(loc.forecast5days)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: _forecast.length,
        itemBuilder: (context, index) {
          final day = _forecast[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Icon(_mapWeatherIcon(day['icon']), size: 32, color: Colors.orange),
              title: Text(
                day['date'],
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(day['desc']),
              trailing: Text(
                "${day['min']}° / ${day['max']}°",
                style: const TextStyle(fontSize: 16),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DayDetailsScreen(day: day),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  IconData _mapWeatherIcon(String code) {
    switch (code) {
      case "01d":
        return Icons.wb_sunny;
      case "01n":
        return Icons.nights_stay;
      case "02d":
      case "02n":
        return Icons.cloud;
      case "09d":
      case "09n":
      case "10d":
      case "10n":
        return Icons.umbrella;
      case "13d":
      case "13n":
        return Icons.ac_unit;
      case "50d":
      case "50n":
        return Icons.grain;
      default:
        return Icons.wb_cloudy;
    }
  }
}

class DayDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> day;

  const DayDetailsScreen({super.key, required this.day});

  @override
  Widget build(BuildContext context)
  {
    final theme = Theme.of(context);
    final textStyle = theme.textTheme.bodyLarge;
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.weatherOn(day['date'])),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.thermostat, size: 48, color: Colors.redAccent),
                    const SizedBox(height: 10),
                    Text(
                      "${day['min']}° / ${day['max']}°",
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      day['desc'] ?? "—",
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _infoCard(Icons.water_drop, loc.humidity, "${day['humidity']}%"),
                _infoCard(Icons.air, loc.wind, loc.windUnit(day['wind'].toString())),
                _infoCard(Icons.thermostat_auto, loc.feelsLike, "${day['feels_like']}°C"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(IconData icon, String label, String value) {
    return Expanded(
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            children: [
              Icon(icon, size: 28, color: Colors.blueAccent),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              Text(
                value,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

