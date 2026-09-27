import 'package:flutter/material.dart';
import 'package:lernilo/debug.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/practice.dart';
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:lernilo/settings.dart';
import 'package:lernilo/utils.dart';
import 'package:provider/provider.dart';

class PageSelector extends StatefulWidget {
  const PageSelector({super.key});

  @override
  State<PageSelector> createState() => _PageSelectorState();
}

class _PageSelectorState extends State<PageSelector> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [HomePage(), DebugPage(), const Settings()];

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

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.read<APIProvider>();

    return Scaffold(
      appBar: AppBar(
        title: TText("nav-home"),
        actions: [
          Loader<Course>(
            future: apiProvider.getCourse(),
            builder: (context, course) => IconButton(
              onPressed: () {
                final currentUnitIndex = course.units
                    .where((unit) => unit.id == course.currentUnit)
                    .first
                    .orderId;
                final currentUnitColor =
                    colors[currentUnitIndex % colors.length];

                apiProvider.resetPracticeState();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Theme(
                      data: Theme.of(context).copyWith(
                        colorScheme: ColorScheme.fromSeed(
                          seedColor: currentUnitColor,
                          brightness: Theme.of(context).brightness,
                        ),
                      ),
                      child: PracticePage(),
                    ),
                  ),
                );
              },
              icon: Icon(Icons.play_arrow),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Loader<Course>(
          future: apiProvider.getCourse(),
          builder: (context, course) {
            final currentUnitId = course.units
                .where((unit) => unit.id == course.currentUnit)
                .first
                .orderId;

            return ListView.builder(
              itemCount: course.units.length,
              itemBuilder: (context, index) {
                final unit = course.units[index];
                final color = colors[index % colors.length];

                return ListTile(
                  title: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(unit.name),
                  ),
                  leading: currentUnitId <= unit.orderId
                      ? Icon(Icons.circle, color: color, size: 32)
                      : Icon(Icons.check, color: Colors.grey, size: 32),
                  onTap: () async {
                    showUsedSentences(
                      context,
                      color,
                      await apiProvider.getContentInformation(
                        unit.exampleSentences,
                        [],
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  void showUsedSentences(
    BuildContext context,
    Color color,
    ContentInformationDetailed contentInformation,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: color,
              brightness: Theme.of(context).brightness,
            ),
          ),
          child: ContentInformationWidget(
            contentInformation: contentInformation,
          ),
        ),
      ),
    );
  }
}

const List<Color> colors = [
  Colors.red,
  Colors.deepOrange,
  Colors.orange,
  Colors.amber,
  Colors.yellow,
  Colors.lime,
  Colors.lightGreen,
  Colors.green,
  Colors.teal,
  Colors.cyan,
  Colors.lightBlue,
  Colors.blue,
  Colors.indigo,
  Colors.deepPurple,
  Colors.purple,
  Colors.pink,
];
