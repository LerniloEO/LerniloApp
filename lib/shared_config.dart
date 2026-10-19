import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

const List<String> _candidateBaseUrls = [
  'http://192.168.178.43:9000/',
  'http://192.168.178.57:9000/',
  'http://192.168.178.59:9000/',
  'https://lernilotest.scaui.dev/',
];

Future<String?> resolveBaseUrl() async {
  for (final candidate in _candidateBaseUrls) {
    try {
      final dio = Dio(
        BaseOptions(
          baseUrl: candidate,
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 3),
        ),
      );
      final response = await dio.get('/health');
      if (response.statusCode == 200 && response.data["health"] == true) {
        return candidate;
      }
    } catch (_) {}
  }
  return null;
}

Map<Locale, String> supportedLocales = {};
Locale? defaultLocale;

Future<void> loadLocales() async {
  final content = await rootBundle.loadString("assets/i18n/locales.json");
  final values = jsonDecode(content);

  for (final entry in values.entries) {
    if (entry.key == "__default__") {
      defaultLocale = Locale(entry.value as String);
    } else {
      supportedLocales[Locale(entry.key)] = entry.value as String;
    }
  }
}
