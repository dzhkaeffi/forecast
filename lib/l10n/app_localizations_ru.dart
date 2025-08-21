// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Прогноз Погоды';

  @override
  String get settings => 'Настройки';

  @override
  String get city => 'Город';

  @override
  String get saveCity => 'Сохранить город';

  @override
  String get darkTheme => 'Тёмная тема';

  @override
  String get fontSize => 'Размер шрифта';

  @override
  String get language => 'Язык приложения';

  @override
  String get humidity => 'Влажность';

  @override
  String get wind => 'Ветер';

  @override
  String get feelsLike => 'Ощущается как';

  @override
  String weatherOn(Object date) {
    return 'Погода на $date';
  }

  @override
  String get forecast5days => 'Прогноз на 5 дней';

  @override
  String get failedToLoad => 'Не удалось загрузить данные о погоде';

  @override
  String weatherIn(Object city) {
    return 'Погода в $city';
  }

  @override
  String windUnit(Object speed) {
    return '$speed м/с';
  }

  @override
  String errorWeather(Object code) {
    return 'Ошибка загрузки погоды: $code';
  }

  @override
  String get errorForecast => 'Ошибка загрузки прогноза';
}
