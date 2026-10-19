import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'provider/api_provider.dart';
import 'provider/theme_provider.dart';
import 'shared_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final baseUrl = await resolveBaseUrl();
  await loadLocales();

  runApp(
    EasyLocalization(
      supportedLocales: supportedLocales.keys.toList(),
      path: 'assets/i18n',
      fallbackLocale: defaultLocale,
      child: MultiProvider(
        providers: [
          if (baseUrl != null)
            ChangeNotifierProvider(
              create: (context) => APIProvider(baseUrl: baseUrl),
            ),
          ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ],
        child: App(serverFound: baseUrl != null),
      ),
    ),
  );

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
}
