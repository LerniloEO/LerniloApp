import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vokabeltrainerapp/providers.dart';
import 'package:vokabeltrainerapp/settings.dart';
import 'package:vokabeltrainerapp/translation_provider.dart';
import 'package:vokabeltrainerapp/utils.dart';

class PageSelector extends StatefulWidget {
  const PageSelector({super.key});

  @override
  State<PageSelector> createState() => _PageSelectorState();
}

class _PageSelectorState extends State<PageSelector> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    Builder(
      builder: (context) {
        return HomePage();
      },
    ),
    NotImplementedPage(
      label: context.watch<TranslationProvider>().t(
        'nav-search-not-implemented',
      ),
    ),
    NotImplementedPage(
      label: context.watch<TranslationProvider>().t(
        'nav-favorites-not-implemented',
      ),
    ),
    const Settings(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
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
            label: context.watch<TranslationProvider>().t('nav-home'),
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: context.watch<TranslationProvider>().t('nav-search'),
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: context.watch<TranslationProvider>().t('nav-favorites'),
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: context.watch<TranslationProvider>().t('nav-settings'),
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        final user = context.read<APIProvider>().user!;
                        final style = TextStyle(fontSize: 15);

                        return Dialog(
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TText(
                                  "home-user-info",
                                  args: {
                                    "name": user.name,
                                    "email": user.email,
                                    "isSuperuser": user.isSuperuser
                                        ? "true"
                                        : "false",
                                    "id": user.id,
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: TText("home-user-info-button"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () async {
                    await context.read<APIProvider>().logout();
                  },
                  child: TText("home-logout-button"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
