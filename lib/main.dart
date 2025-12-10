import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import "package:lernilo/login.dart";
import 'package:lernilo/navigation_service.dart';
import 'package:lernilo/providers.dart';
import 'package:lernilo/translation_provider.dart';
import 'package:lernilo/widgets.dart';

import 'theme_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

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
