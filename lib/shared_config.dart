import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter/services.dart';
import 'package:http_cache_file_store/http_cache_file_store.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import 'models/course.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

const String appVersion = "1.0";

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

final supportedManifestVersion = 2;

Manifest? currentManifest;
bool incompatibleManifestVersion = false;

Future<void> getCurrentVersionManifest() async {
  final dio = await _getCachedDio();

  final connectivity = await Connectivity().checkConnectivity();

  if (connectivity.contains(ConnectivityResult.none)) {
    debugPrint("No connection; no manifest");
    return;
  }

  try {
    final response = await dio.get(
      "https://api.github.com/repos/LerniloEO/Lernilo/releases/latest",
      options: Options(
        headers: {
          "Accept": "application/vnd.github+json",
          "X-GitHub-Api-Version": "2026-03-10",
        },
      ),
    );
    final assets = response.data!["assets"] as List;

    final manifestUrl =
        assets.firstWhere(
              (asset) => asset["name"] == "manifest.json",
            )["browser_download_url"]
            as String;

    final manifestResponse = await dio.get(
      manifestUrl,
      options: Options(responseType: ResponseType.plain),
    );
    final manifestJson =
        jsonDecode(manifestResponse.data!) as Map<String, dynamic>;

    if (manifestJson["version"] as int > supportedManifestVersion) {
      incompatibleManifestVersion = true;
      return;
    }

    final manifest = Manifest.fromJson(manifestJson);

    for (final lang in manifest.languages) {
      final asset = assets.firstWhere(
        (asset) => asset["name"] == lang.assetName,
      );
      lang.downloadUrl = asset["browser_download_url"] as String;
    }

    currentManifest = manifest;
  } on DioException {
    // Do nothing
  }
}

Future<Dio> _getCachedDio() async {
  final directory = await getApplicationCacheDirectory();
  final cacheStore = FileCacheStore("${directory.path}/cache");

  final cacheOptions = CacheOptions(
    store: cacheStore,
    policy: CachePolicy.refreshForceCache,
    hitCacheOnNetworkFailure: true,
    hitCacheOnErrorCodes: [403, 429, 500, 502, 503, 504],
    maxStale: const Duration(hours: 24),
  );
  final dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  );
  dio.interceptors.add(DioCacheInterceptor(options: cacheOptions));

  return dio;
}
