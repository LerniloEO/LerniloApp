import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'database.dart';
import 'models/router.dart';
import 'pages/about.dart';
import 'pages/home.dart';
import 'pages/lists.dart';
import 'pages/practice.dart';
import 'pages/settings.dart';
import 'pages/setup.dart';
import 'provider/api_provider.dart';
import 'shared_config.dart';
import 'widgets/course.dart';
import 'widgets/utils.dart';

class APIProviderRouterRefresh extends ChangeNotifier {
  APIProviderRouterRefresh(this.apiProvider)
    : _isLoading = apiProvider.isLoading,
      _supportedLanguages = apiProvider.supportedLanguages {
    apiProvider.addListener(_onAPIProviderChanged);
  }

  final APIProvider apiProvider;
  bool _isLoading;
  List<SupportedLanguage> _supportedLanguages;

  void _onAPIProviderChanged() {
    final isLoading = apiProvider.isLoading;
    final supportedLanguages = apiProvider.supportedLanguages;

    if (_isLoading == isLoading && _supportedLanguages == supportedLanguages) {
      return;
    }
    _isLoading = isLoading;
    _supportedLanguages = supportedLanguages;
    notifyListeners();
  }

  @override
  void dispose() {
    apiProvider.removeListener(_onAPIProviderChanged);
    super.dispose();
  }
}

GoRouter createRouter(APIProvider apiProvider) {
  return GoRouter(
    navigatorKey: appNavigatorKey,
    refreshListenable: APIProviderRouterRefresh(apiProvider),
    initialLocation: "/home",
    redirect: ((context, state) {
      final location = state.matchedLocation;

      if (apiProvider.isLoading && location != "/loading") {
        return "/loading";
      } else if (!apiProvider.isLoading && location == "/loading") {
        return "/home";
      }

      if (!apiProvider.isLoading && apiProvider.supportedLanguages.isEmpty) {
        return "/setup";
      }

      if (location == "/") return "/home";

      return null;
    }),
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (_, _, navigationShell) =>
            AppView(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: "/home", builder: (context, state) => HomePage()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: "/lists",
                builder: (context, state) => LikedSentencesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: "/settings",
                builder: (context, state) => Settings(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: "/used-sentences",
        builder: (context, state) {
          final args = state.extra as SentenceInformationRouterArguments;

          return Theme(
            data: themeFromColor(context, args.color),
            child: SentenceInformationWidget(sentences: args.sentences),
          );
        },
      ),
      GoRoute(
        path: "/loading",
        builder: (context, state) => Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
      GoRoute(path: "/practice", builder: (context, state) => PracticePage()),
      GoRoute(
        path: "/licences",
        builder: (context, state) => LicensePage(
          applicationName: "Lernilo",
          applicationVersion: appVersion,
          applicationIcon: SizedBox(
            width: 40,
            height: 40,
            child: Image(
              image: AssetImage("assets/images/runtime/icon_inverted.png"),
            ),
          ),
        ),
      ),
      GoRoute(path: "/setup", builder: (context, state) => SetupPage()),
      GoRoute(
        path: "/about-sentences",
        builder: (context, state) => AboutSentencesPage(),
      ),
    ],
  );
}

class AppView extends StatelessWidget {
  const AppView({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: navigationShell.goBranch,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: context.tr("nav-home"),
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: context.tr("nav-liked-sentences"),
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: context.tr("nav-settings"),
          ),
        ],
      ),
    );
  }
}
