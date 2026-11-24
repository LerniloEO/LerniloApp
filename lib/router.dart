import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'models/router.dart';
import 'pages/auth.dart';
import 'pages/debug.dart';
import 'pages/home.dart';
import 'pages/lists.dart';
import 'pages/practice.dart';
import 'pages/settings.dart';
import 'provider/api_provider.dart';
import 'shared_config.dart';
import 'widgets/course.dart';
import 'widgets/utils.dart';

class APIProviderRouterRefresh extends ChangeNotifier {
  APIProviderRouterRefresh(this.apiProvider)
    : _isLoading = apiProvider.isLoading,
      _isLoggedIn = apiProvider.isLoggedIn {
    apiProvider.addListener(_onAPIProviderChanged);
  }

  final APIProvider apiProvider;

  bool _isLoading;
  bool _isLoggedIn;

  void _onAPIProviderChanged() {
    final isLoading = apiProvider.isLoading;
    final isLoggedIn = apiProvider.isLoggedIn;

    if (_isLoading == isLoading && _isLoggedIn == isLoggedIn) {
      return;
    }

    _isLoading = isLoading;
    _isLoggedIn = isLoggedIn;

    notifyListeners();
  }

  @override
  void dispose() {
    apiProvider.removeListener(_onAPIProviderChanged);
    super.dispose();
  }
}

GoRouter createRouter(APIProvider? apiProvider, bool serverFound) {
  final publicRoutes = ["/login", "/signup", "/loading", "/offline-info"];

  return GoRouter(
    navigatorKey: appNavigatorKey,
    refreshListenable: apiProvider != null
        ? APIProviderRouterRefresh(apiProvider)
        : null,
    initialLocation: "/home",
    redirect: ((context, state) {
      final location = state.matchedLocation;

      if (!serverFound) {
        return "/offline-info";
      }

      if (apiProvider!.isLoading && location != "/loading") {
        return "/loading";
      } else if (!apiProvider.isLoading && location == "/loading") {
        if (apiProvider.isLoggedIn) {
          return "/home";
        } else {
          return "/login";
        }
      }

      if (!apiProvider.isLoggedIn && !publicRoutes.contains(location)) {
        return "/login";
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
              GoRoute(path: "/debug", builder: (context, state) => DebugPage()),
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
      GoRoute(path: "/login", builder: (context, state) => LoginPage()),
      GoRoute(path: "/signup", builder: (context, state) => SignupPage()),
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
      GoRoute(
        path: "/offline-info",
        builder: (context, state) => ErrorScaffold(
          message: context.tr("error-offline"),
          error: context.tr("error-offline-subtitle"),
          useAppBar: false,
        ),
      ),
      GoRoute(
        path: "/practice",
        builder: (context, state) {
          return PracticePage();
        },
      ),
      GoRoute(
        path: "/licences",
        builder: (context, state) =>
            LicensePage(applicationName: "Lernilo", applicationVersion: "1.0"),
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
            icon: Icon(Icons.bug_report),
            label: context.tr("nav-debug"),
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
