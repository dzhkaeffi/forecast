// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Weather App';

  @override
  String get settings => 'Settings';

  @override
  String get city => 'City';

  @override
  String get saveCity => 'Save City';

  @override
  String get darkTheme => 'Dark Theme';

  @override
  String get fontSize => 'Font Size';

  @override
  String get language => 'App Language';

  @override
  String get humidity => 'Humidity';

  @override
  String get wind => 'Wind';

  @override
  String get feelsLike => 'Feels Like';

  @override
  String weatherOn(Object date) {
    return 'Weather on $date';
  }

  @override
  String get forecast5days => '5-day Forecast';

  @override
  String get failedToLoad => 'Failed to load weather data';

  @override
  String weatherIn(Object city) {
    return 'Weather in $city';
  }

  @override
  String windUnit(Object speed) {
    return '$speed m/s';
  }

  @override
  String errorWeather(Object code) {
    return 'Failed to load weather: $code';
  }

  @override
  String get errorForecast => 'Failed to load forecast';
}
