import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/weather_service.dart';
import '../providers/settings_provider.dart';
import '../theme/app_colors.dart';
import 'package:forecast_applicaton/l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  Map<String, dynamic>? _weatherData;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    final city = context.read<SettingsProvider>().city;
    final settings = context.read<SettingsProvider>();
    try {
      final data = await _weatherService.fetchWeather(city, settings.locale);
      setState(() {
        _weatherData = data;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
      debugPrint("Ошибка: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final cardColor = isDark ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final subTextColor = isDark ? AppColors.darkSubText : AppColors.lightSubText;
    final accentColor = isDark ? AppColors.darkAccent : AppColors.lightAccent;

    final gradientTop = isDark ? AppColors.darkBackgroundTop : AppColors.lightBackgroundTop;
    final gradientBottom = isDark ? AppColors.darkBackgroundBottom : AppColors.lightBackgroundBottom;

    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_weatherData == null) {
      return Scaffold(
        appBar: AppBar(title: Text(loc.appTitle)),
        body: Center(child: Text(loc.failedToLoad)),
      );
    }

    final main = _weatherData!['main'];
    final weather = _weatherData!['weather'][0];
    final wind = _weatherData!['wind'];

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.weatherIn(_weatherData!['name'])),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadWeather,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () async {
              final changed = await Navigator.pushNamed(context, '/settings');
              if (changed == true && mounted) _loadWeather();
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [gradientTop, gradientBottom],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: RefreshIndicator(
          onRefresh: _loadWeather,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                color: cardColor,
                elevation: 8,
                shadowColor: Colors.black45,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "${main['temp'].round()}°C",
                        style: TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Icon(
                        _mapWeatherIcon(weather['icon']),
                        size: 72,
                        color: Colors.orangeAccent,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "${weather['description']}",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: subTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Card(
                color: cardColor,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _infoTile(Icons.water_drop, loc.humidity, "${main['humidity']}%", textColor, subTextColor, accentColor),
                      _infoTile(
                        Icons.air,
                        loc.wind,
                        loc.windUnit(wind['speed'].toString()),
                        textColor,
                        subTextColor,
                        accentColor,
                      ),
                      _infoTile(Icons.thermostat, loc.feelsLike, "${main['feels_like'].round()}°C", textColor, subTextColor, accentColor),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Card(
                color: cardColor,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: Icon(Icons.calendar_today, color: accentColor),
                  title: Text(
                    loc.forecast5days,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: textColor),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios, size: 18, color: subTextColor),
                  onTap: () => Navigator.pushNamed(context, '/details'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value, Color textColor, Color subTextColor, Color accentColor) {
    return Column(
      children: [
        Icon(icon, size: 30, color: accentColor),
        const SizedBox(height: 6),
        Text(label, style: TextStyle(fontSize: 14, color: subTextColor)),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
      ],
    );
  }

  IconData _mapWeatherIcon(String code) {
    switch (code) {
      case "01d": return Icons.wb_sunny;
      case "01n": return Icons.nights_stay;
      case "02d":
      case "02n": return Icons.cloud;
      case "09d":
      case "09n":
      case "10d":
      case "10n": return Icons.umbrella;
      case "13d":
      case "13n": return Icons.ac_unit;
      case "50d":
      case "50n": return Icons.grain;
      default: return Icons.wb_cloudy;
    }
  }
}
