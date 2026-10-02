import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/course.dart';
import '../models/router.dart';
import '../provider/api_provider.dart';
import '../provider/translation_provider.dart';
import '../widgets/utils.dart';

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

                context.push("/practice", extra: currentUnitColor);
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
                    final contentInformation = await apiProvider
                        .getContentInformation(unit.exampleSentences, []);

                    if (context.mounted) {
                      showUsedSentences(context, color, contentInformation);
                    }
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
    context.push(
      "/content-information",
      extra: ContentInformationRouterArguments(
        contentInformation: contentInformation,
        color: color,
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
