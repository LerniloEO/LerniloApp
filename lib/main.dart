import 'package:flutter/material.dart';
import "package:lernilo/login.dart";
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/provider/theme_provider.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:lernilo/shared_config.dart';
import 'package:lernilo/widgets.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await resolveBaseUrl();

  final translationProvider = TranslationProvider();
  await translationProvider.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => APIProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => translationProvider),
      ],
      child: App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: appNavigatorKey,
      debugShowCheckedModeBanner: false,
      themeMode: context.watch<ThemeProvider>().themeMode,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: AuthGate(child: PageSelector()),
    );
  }
}
