import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import "package:vokabeltrainerapp/login.dart";
import 'package:vokabeltrainerapp/navigation_service.dart';
import 'package:vokabeltrainerapp/providers.dart';
import 'package:vokabeltrainerapp/widgets.dart';

import 'theme_provider.dart';

Future<void> main() async {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => APIProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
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
