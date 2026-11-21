import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import '../models/course.dart';
import '../models/router.dart';
import '../provider/api_provider.dart';
import '../widgets/utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ItemScrollController _scrollController = ItemScrollController();

  final ItemPositionsListener _positionsListener =
      ItemPositionsListener.create();

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();
    final course = apiProvider.course!;
    final currentUnitIndex = course.units.indexWhere(
      (unit) => unit.id == course.currentUnit,
    );
    final currentUnitOrderId = currentUnitIndex >= 0
        ? course.units[currentUnitIndex].orderId
        : null;

    final currentUnitColor = colors[currentUnitIndex % colors.length];

    return Theme(
      data: themeFromColor(context, currentUnitColor),
      child: Scaffold(
        appBar: AppBar(
          title: TText("nav-home"),
          actions: [
            IconButton(
              onPressed: () {
                apiProvider.resetPracticeState();
                context.push("/practice", extra: currentUnitColor);
              },
              icon: Icon(Icons.play_arrow),
              tooltip: context.tr("nav-practice"),
            ),
          ],
        ),
        floatingActionButton: ValueListenableBuilder(
          valueListenable: _positionsListener.itemPositions,
          builder: (context, positions, child) {
            final visibility = getItemVisibility(currentUnitIndex, positions);

            if (visibility == ItemVisibility.visible) {
              return const SizedBox.shrink();
            }

            return FloatingActionButton(
              onPressed: currentUnitIndex < 0 || !_scrollController.isAttached
                  ? null
                  : () => _scrollController.scrollTo(
                      index: currentUnitIndex,
                      duration: Duration(seconds: 1),
                      curve: Curves.easeInOut,
                    ),
              child: Icon(switch (visibility) {
                ItemVisibility.above => Icons.arrow_upward,
                ItemVisibility.below => Icons.arrow_downward,
                _ => Icons.my_location,
              }),
            );
          },
        ),
        body: SafeArea(
          child: ScrollablePositionedList.builder(
            itemScrollController: _scrollController,
            itemPositionsListener: _positionsListener,
            initialScrollIndex: currentUnitIndex,
            itemCount: course.units.length,
            itemBuilder: (context, index) {
              final unit = course.units[index];
              final color = colors[index % colors.length];

              final icon =
                  currentUnitOrderId != null &&
                      currentUnitOrderId <= unit.orderId
                  ? currentUnitOrderId == unit.orderId
                        ? Icon(Icons.play_arrow, color: color, size: 64)
                        : Icon(Icons.circle, color: color, size: 48)
                  : Icon(Icons.remove, color: Colors.grey, size: 48);

              final left = 0.7 * sin(index / 2);

              return ListTile(
                title: Row(
                  mainAxisSize: .max,
                  children: [
                    Text("${index + 1}"),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Align(
                          alignment: Alignment(left, 0),
                          child: icon,
                        ),
                      ),
                    ),
                  ],
                ),
                onTap: () => showUnitDialog(
                  context,
                  course.currentUnit == course.units[index].id
                      ? () {
                          apiProvider.resetPracticeState();
                          context.push("/practice", extra: color);
                        }
                      : null,
                  () async {
                    final contentInformation = await apiProvider
                        .getContentInformation(unit.exampleSentences, []);
                    if (context.mounted) {
                      showUsedSentences(context, color, contentInformation);
                    }
                  },
                ),
              );
            },
          ),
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

  void showUnitDialog(
    BuildContext context,
    void Function()? practice,
    void Function()? usedSentences,
  ) async {
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          children: [
            OutlinedButton(
              onPressed: practice != null
                  ? () {
                      context.pop();
                      practice.call();
                    }
                  : null,
              child: TText("nav-practice"),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisSize: .max,
              children: [
                OutlinedButton(
                  onPressed: () => context.pop(),
                  child: Text(
                    MaterialLocalizations.of(context).backButtonTooltip,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: usedSentences != null
                        ? () {
                            context.pop();
                            usedSentences.call();
                          }
                        : null,
                    child: TText("practice-content-information-header"),
                  ),
                ),
              ],
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actionsPadding: EdgeInsets.all(0),
        contentPadding: EdgeInsets.all(16),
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

enum ItemVisibility { visible, above, below, unknown }

ItemVisibility getItemVisibility(
  int targetIndex,
  Iterable<ItemPosition> positions,
) {
  final visibleItems = positions.toList();

  if (visibleItems.any((item) => item.index == targetIndex)) {
    return ItemVisibility.visible;
  }

  if (visibleItems.isEmpty) {
    return ItemVisibility.unknown;
  }

  final minIndex = visibleItems.map((item) => item.index).reduce(min);

  final maxIndex = visibleItems.map((item) => item.index).reduce(max);

  if (targetIndex < minIndex) {
    return ItemVisibility.above;
  }

  if (targetIndex > maxIndex) {
    return ItemVisibility.below;
  }

  return ItemVisibility.unknown;
}
