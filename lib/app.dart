import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:l10n_esperanto/l10n_esperanto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'provider/api_provider.dart';
import 'provider/settings.dart';
import 'router.dart';
import 'widgets/utils.dart';

class App extends StatefulWidget {
  final bool serverFound;

  const App({super.key, required this.serverFound});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter router;

  @override
  void initState() {
    super.initState();

    APIProvider? apiProvider;
    try {
      apiProvider = context.read<APIProvider>();
    } on ProviderNotFoundException {
      apiProvider = null;
    }
    router = createRouter(apiProvider, widget.serverFound);
  }

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    APIProvider? apiProvider;
    try {
      apiProvider = context.watch<APIProvider>();
    } on ProviderNotFoundException {
      apiProvider = null;
    }

    final settingsProvider = context.watch<SettingsProvider>();

    ThemeData themedLight = ThemeData.light();
    ThemeData themedDark = ThemeData.dark();

    if (settingsProvider.automaticColors) {
      final unitColor = currentUnitColorForCourse(apiProvider?.course);

      if (unitColor != null) {
        themedLight = ThemeData(
          brightness: Brightness.light,
          colorScheme: ColorScheme.fromSeed(
            seedColor: unitColor,
            brightness: Brightness.light,
          ),
        );
        themedDark = ThemeData(
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
            seedColor: unitColor,
            brightness: Brightness.dark,
          ),
        );
      }
    }

    return MaterialApp.router(
      routerConfig: router,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: [
        ...GlobalMaterialLocalizations.delegates,
        context.localizationDelegates.first,
        MaterialLocalizationsEo.delegate,
        CupertinoLocalizationsEo.delegate,
      ],
      debugShowCheckedModeBanner: false,
      themeMode: context.watch<SettingsProvider>().themeMode,
      theme: themedLight.copyWith(scaffoldBackgroundColor: Colors.grey[100]),
      darkTheme: themedDark.copyWith(
        scaffoldBackgroundColor: Colors.grey[1000],
      ),
    );
  }
}
