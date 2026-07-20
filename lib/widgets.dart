import 'package:flutter/material.dart';
import 'package:lernilo/debug.dart';
import 'package:lernilo/practice.dart';
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:lernilo/settings.dart';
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
    DebugPage(),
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
            icon: Icon(Icons.bug_report),
            label: 'Debug', // TODO: translate or remove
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
          child: ElevatedButton(
            onPressed: () {
              final apiProvider = context.read<APIProvider>();
              apiProvider.resetPracticeState();

              print("opened");
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PracticeScreen(
                    onFinish: () {
                      print("closed");
                      Navigator.pop(context);
                    },
                  ),
                ),
              );
            },
            child: Text("Start lesson"),
          ),
        ),
      ),
    );
  }
}
