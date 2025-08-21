// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'Ilmarakendus';

  @override
  String get settings => 'Seaded';

  @override
  String get city => 'Linn';

  @override
  String get saveCity => 'Salvesta linn';

  @override
  String get darkTheme => 'Tume teema';

  @override
  String get fontSize => 'Fondi suurus';

  @override
  String get language => 'Rakenduse keel';

  @override
  String get humidity => 'Õhuniiskus';

  @override
  String get wind => 'Tuul';

  @override
  String get feelsLike => 'Tundub nagu';

  @override
  String weatherOn(Object date) {
    return 'Ilm $date';
  }

  @override
  String get forecast5days => '5-päeva prognoos';

  @override
  String get failedToLoad => 'Ilmateate laadimine ebaõnnestus';

  @override
  String weatherIn(Object city) {
    return 'Ilm linnas $city';
  }

  @override
  String windUnit(Object speed) {
    return '$speed m/s';
  }

  @override
  String errorWeather(Object code) {
    return 'Ilmateate laadimine ebaõnnestus: $code';
  }

  @override
  String get errorForecast => 'Prognoosi laadimine ebaõnnestus';
}
