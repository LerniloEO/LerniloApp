import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

/// Ordered list of candidate API server base URLs.
const List<String> _candidateBaseUrls = [
  'http://192.168.178.43:9000/',
  'http://192.168.178.57:9000/',
  'http://192.168.178.59:9000/',
  'https://lernilotest.scaui.dev/',
];

String baseUrl = _candidateBaseUrls.first;

Future<void> resolveBaseUrl() async {
  print("resolving url...");
  for (final candidate in _candidateBaseUrls) {
    try {
      final dio = Dio(
        BaseOptions(
          baseUrl: candidate,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 3),
        ),
      );
      final response = await dio.get('/');
      if (response.statusCode != null && response.statusCode! < 500) {
        print("using url $candidate");
        baseUrl = candidate;
        return;
      } else {
        print(response.data);
      }
    } catch (e) {
      print(e);
    }
  }
  // None responded; keep the default (first candidate)
  baseUrl = _candidateBaseUrls.first;
}
