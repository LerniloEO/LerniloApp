import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import "package:lernilo/login.dart";
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/provider/theme_provider.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:lernilo/shared_config.dart';
import 'package:lernilo/utils.dart';
import 'package:lernilo/widgets.dart';
import 'package:provider/provider.dart';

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

class App extends StatelessWidget {
  final bool serverFound;

  const App({super.key, required this.serverFound});

  @override
  Widget build(BuildContext context) {
    final translationProvider = context.watch<TranslationProvider>();

    return MaterialApp(
      navigatorKey: appNavigatorKey,
      debugShowCheckedModeBanner: false,
      themeMode: context.watch<ThemeProvider>().themeMode,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.grey[1000],
      ),
      home: serverFound
          ? AuthGate(child: PageSelector())
          : Scaffold(
              body: Center(
                child: ErrorDisplay(
                  message: translationProvider.t("error-offline"),
                  error: translationProvider.t("error-offline-subtitle"),
                ),
              ),
            ),
    );
  }
}
