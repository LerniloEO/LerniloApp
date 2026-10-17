import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'provider/api_provider.dart';
import 'provider/theme_provider.dart';
import 'provider/translation_provider.dart';
import 'shared_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final baseUrl = await resolveBaseUrl();

  final translationProvider = TranslationProvider();
  await translationProvider.initialize();

  runApp(
    MultiProvider(
      providers: [
        if (baseUrl != null)
          ChangeNotifierProvider(
            create: (context) => APIProvider(baseUrl: baseUrl),
          ),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => translationProvider),
      ],
      child: App(serverFound: baseUrl != null),
    ),
  );

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
}
