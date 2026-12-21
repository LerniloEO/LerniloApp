import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:intl4x/list_format.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import '../database.dart';
import '../provider/api_provider.dart';
import '../shared_config.dart';
import '../widgets/operations.dart';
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
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) => checkForUpdates());
  }

  void checkForUpdates() async {
    if (incompatibleManifestVersion) {
      ScaffoldMessenger.of(context).showMaterialBanner(
        MaterialBanner(
          content: TText("outdated-app-version"),
          actions: [
            TextButton(
              onPressed: () =>
                  ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
              child: TText("button-dismiss"),
            ),
          ],
        ),
      );
      return;
    }

    final updates = await context.read<APIProvider>().checkForLanguageUpdates(
      context.read<Database>(),
    );

    if (updates.isNotEmpty && mounted) {
      final updateList = updates
          .map((l) => l.name)
          .toList(growable: false)
          .joinAnd(locale: Locale.parse(context.locale.languageCode));

      final apiProvider = context.read<APIProvider>();

      final tasks = [
        for (final language in updates)
          () => apiProvider.installLanguage(language),
      ];

      ScaffoldMessenger.of(context).showMaterialBanner(
        MaterialBanner(
          content: Text(
            context.plural(
              "updates-available",
              updates.length,
              args: [updateList],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await showDialog(
                  context: context,
                  builder: (context) => ProgressDialog(
                    title: TText("settings-course-language-update-progress"),
                    failedMessage: context.tr(
                      "settings-course-language-update-failed",
                    ),
                    tasks: tasks,
                  ),
                );
                if (mounted) {
                  ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
                }
              },
              child: TText("button-update"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();
    final course = apiProvider.course!;
    final currentUnitOrderId = course.currentUnitIndex >= 0
        ? course.units[course.currentUnitIndex].orderId
        : null;

    return Scaffold(
      appBar: AppBar(
        title: TText("nav-home"),
        actions: [
          IconButton(
            onPressed: () {
              apiProvider.resetPracticeState();
              context.push("/practice");
            },
            icon: Icon(Icons.play_arrow),
            tooltip: context.tr("practice-start"),
          ),
        ],
      ),
      floatingActionButton: ValueListenableBuilder(
        valueListenable: _positionsListener.itemPositions,
        builder: (context, positions, child) {
          final visibility = getItemVisibility(
            course.currentUnitIndex,
            positions,
          );

          if (visibility == ItemVisibility.visible) {
            return const SizedBox.shrink();
          }

          return FloatingActionButton(
            onPressed:
                course.currentUnitIndex < 0 || !_scrollController.isAttached
                ? null
                : () => _scrollController.scrollTo(
                    index: course.currentUnitIndex,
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
          initialScrollIndex: course.currentUnitIndex,
          itemCount: course.units.length,
          itemBuilder: (context, index) {
            final unit = course.units[index];
            final color = colors[index % colors.length];
            final unitStatusKey = currentUnitOrderId == null
                ? "home-unit-not-started"
                : currentUnitOrderId == unit.orderId
                ? "home-unit-current"
                : currentUnitOrderId < unit.orderId
                ? "home-unit-upcoming"
                : "home-unit-previous";
            final semanticLabel = context.tr(
              unitStatusKey,
              args: ["${index + 1}"],
            );

            final icon =
                currentUnitOrderId != null && currentUnitOrderId <= unit.orderId
                ? currentUnitOrderId == unit.orderId
                      ? Icon(Icons.play_arrow, color: color, size: 64)
                      : Icon(Icons.circle, color: color, size: 48)
                : Icon(Icons.remove, color: Colors.grey, size: 48);

            final left = 0.7 * sin(index / 2);

            void onTap() => showUnitDialog(
              context,
              course.currentUnitIndex == index
                  ? () {
                      apiProvider.resetPracticeState();
                      context.push("/practice", extra: color);
                    }
                  : null,
              () => showUsedSentences(
                context,
                color,
                unit.exampleSentences.split(","),
                language: unit.lang,
              ),
            );

            return Semantics(
              label: semanticLabel,
              button: true,
              onTap: onTap,
              child: ExcludeSemantics(
                child: ListTile(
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
                  onTap: onTap,
                ),
              ),
            );
          },
        ),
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
              child: TText("practice-start"),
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
                    child: TText("practice-used-sentences-header"),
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
