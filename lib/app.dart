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
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter router;

  @override
  void initState() {
    super.initState();

    final apiProvider = context.read<APIProvider>();
    router = createRouter(apiProvider);
  }

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();
    final settingsProvider = context.watch<SettingsProvider>();

    ThemeData themedLight = ThemeData.light();
    ThemeData themedDark = ThemeData.dark();

    if (settingsProvider.automaticColors) {
      final unitColor = currentUnitColorForCourse(apiProvider.course);

      themedLight = themeFromColor(
        context,
        unitColor,
        brightness: Brightness.light,
      );
      themedDark = themeFromColor(
        context,
        unitColor,
        brightness: Brightness.dark,
      );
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
