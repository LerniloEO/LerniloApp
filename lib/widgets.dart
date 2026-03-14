import 'package:flutter/material.dart';
import 'package:lernilo/course_widgets.dart';
import 'package:lernilo/settings.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:lernilo/utils.dart';
import 'package:lernilo/vocab_management_widgets.dart';
import 'package:provider/provider.dart';

class PageSelector extends StatefulWidget {
  const PageSelector({super.key});

  @override
  State<PageSelector> createState() => _PageSelectorState();
}

class _PageSelectorState extends State<PageSelector> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    HomePage(),
    VocabListsView(),
    NotImplementedPage(label: 'nav-favorites-not-implemented'),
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
            label: context.watch<TranslationProvider>().t('nav-vocabularies'),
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
      appBar: AppBar(title: TText("nav-home")),
      backgroundColor: Theme.of(context).colorScheme.surface,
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
                                  style: style,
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
