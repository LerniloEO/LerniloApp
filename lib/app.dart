import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'provider/api_provider.dart';
import 'provider/theme_provider.dart';
import 'provider/translation_provider.dart';
import 'router.dart';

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
    final translationProvider = context.read<TranslationProvider>();

    router = createRouter(apiProvider, translationProvider, widget.serverFound);
  }

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      themeMode: context.watch<ThemeProvider>().themeMode,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.grey[1000],
      ),
    );
  }
}
