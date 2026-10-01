import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/auth.dart';
import 'pages/debug.dart';
import 'pages/home.dart';
import 'pages/settings.dart';
import 'provider/api_provider.dart';
import 'provider/theme_provider.dart';
import 'provider/translation_provider.dart';
import 'shared_config.dart';
import 'widgets/utils.dart';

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

class PageSelector extends StatefulWidget {
  const PageSelector({super.key});

  @override
  State<PageSelector> createState() => _PageSelectorState();
}

class _PageSelectorState extends State<PageSelector> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    const HomePage(),
    const DebugPage(),
    const Settings(),
  ];

  @override
  Widget build(BuildContext context) {
    var translationProvider = context.watch<TranslationProvider>();

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: translationProvider.t("nav-home"),
          ),
          NavigationDestination(
            icon: Icon(Icons.bug_report),
            label: translationProvider.t("nav-debug"),
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: translationProvider.t("nav-settings"),
          ),
        ],
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  final Widget child;

  const AuthGate({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.select<APIProvider, bool>(
      (state) => state.isLoggedIn,
    );
    final isLoading = context.select<APIProvider, bool>(
      (state) => state.isLoading,
    );

    if (isLoading) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      );
    }

    return isLoggedIn ? child : Scaffold(body: LoginPage());
  }
}
