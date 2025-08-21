import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';

class WeatherService {
  String get apiKey => dotenv.env['API_KEY'] ?? "";
  String get baseUrl => dotenv.env['BASE_URL'] ?? "";

  String _mapLocaleToLang(Locale locale) {
    switch (locale.languageCode) {
      case "ru":
        return "ru";
      case "et":
        return "et";
      case "en":
      default:
        return "en";
    }
  }

  Future<Map<String, dynamic>> fetchWeather(String city, Locale locale) async {
    final lang = _mapLocaleToLang(locale);
    final url = Uri.parse(
      "$baseUrl/weather?q=$city&appid=$apiKey&units=metric&lang=$lang",
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        "Error fetching weather data: ${response.statusCode}",
      );
    }
  }

  Future<List<Map<String, dynamic>>> fetchForecast(String city, Locale locale) async {
    final lang = _mapLocaleToLang(locale);
    final url = Uri.parse(
      "$baseUrl/forecast?q=$city&appid=$apiKey&units=metric&lang=$lang",
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final Map<String, Map<String, dynamic>> daily = {};

      for (var item in data['list']) {
        final date = item['dt_txt'].split(" ")[0]; // yyyy-mm-dd
        final main = item['main'];
        final weather = item['weather'][0];
        final wind = item['wind'];

        if (!daily.containsKey(date)) {
          daily[date] = {
            'date': date,
            'min': main['temp_min'].round(),
            'max': main['temp_max'].round(),
            'desc': weather['description'],
            'icon': weather['icon'],
            'humidity': main['humidity'],
            'wind': wind['speed'],
            'feels_like': main['feels_like'].round(),
          };
        } else {
          daily[date]!['min'] =
          (main['temp_min'].round() < daily[date]!['min'])
              ? main['temp_min'].round()
              : daily[date]!['min'];

          daily[date]!['max'] =
          (main['temp_max'].round() > daily[date]!['max'])
              ? main['temp_max'].round()
              : daily[date]!['max'];
        }
      }

      return daily.values.toList();
    } else {
      throw Exception("Error fetching forecast: ${response.statusCode}");
    }
  }
}
