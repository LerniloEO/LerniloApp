import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vokabeltrainerapp/providers.dart';
import 'package:vokabeltrainerapp/settings.dart';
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
    const NotImplementedPage(label: 'Search'),
    const NotImplementedPage(label: 'Favorites'),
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
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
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
                                Text("Name: ${user.name}", style: style),
                                Text("Email: ${user.email}", style: style),
                                Text("IsSuperuser: ${user.isSuperuser}"),
                                Text("ID: ${user.id}", style: style),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: Text("See user data"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () async {
                    await context.read<APIProvider>().logout();
                  },
                  child: Text("Logout"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
