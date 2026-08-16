import 'package:dio/dio.dart';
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
          connectTimeout: const Duration(seconds: 15),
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
