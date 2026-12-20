import 'package:drift/drift.dart';
import 'package:material_ui/material_ui.dart';

import '../../database.dart';
import '../poly_fsrs.dart';

Future<void> introduceSentences(
  Database database,
  List<String> sentenceIds,
  List<String> tags, {
  bool markTagAsOld = true,
}) async {
  final sentences = await (database.select(
    database.sentences,
  )..where((s) => s.id.isIn(sentenceIds))).get();

  final polyFSRS = PolyFSRS(database: database);
  if (markTagAsOld) {
    await polyFSRS.markTagsAsOld();
  }
  await polyFSRS.registerOptions(sentences, tags);
}

Future<void> updateCurrentUnit(Database database, Unit unit) async {
  await database
      .into(database.courseProgress)
      .insertOnConflictUpdate(
        CourseProgressCompanion.insert(
          id: const Value(1),
          lang: unit.lang,
          currentUnit: Value(unit.id),
        ),
      );
}

Future<void> introduceUnit(Database database, Unit unit) async {
  final newSentenceIds = unit.newSentences.split(",");
  final newTags = unit.newTags.split(",");
  await introduceSentences(database, newSentenceIds, newTags);

  await updateCurrentUnit(database, unit);
}

Future<bool> introduceNextUnit(Database database) async {
  final progress = await database.getOrCreateCourseProgress();

  if (progress.currentUnit == null) {
    // Introduce 1. unit
    final firstUnit =
        await (database.select(
              database.units,
            )..where((u) => u.orderId.equals(0) & u.lang.equals(progress.lang)))
            .getSingle();

    await introduceUnit(database, firstUnit);
    return false;
  }

  // Load current unit
  final unit = await _getCurrentUnit(database, progress);

  final nextUnitOrderId = unit.orderId + 1;

  final nextUnit =
      await (database.select(database.units)..where(
            (u) =>
                u.orderId.equals(nextUnitOrderId) &
                u.lang.equals(progress.lang),
          ))
          .getSingleOrNull();
  if (nextUnit == null) return true;

  await introduceUnit(database, nextUnit);
  return false;
}

Future<bool> shouldIntroduceNextUnit(Database database) async {
  final polyFSRS = PolyFSRS(database: database);
  await polyFSRS.loadScheduler();
  final currentLearningTags = await polyFSRS.getCurrentLearningTags();

  for (final tag in currentLearningTags) {
    final card = await polyFSRS.loadCard(tag);
    final retrievability = polyFSRS.scheduler?.getCardRetrievability(
      card,
      currentDateTime: DateTime.now().add(Duration(days: 2)),
    );

    debugPrint("$tag $retrievability");
    if (retrievability == null || retrievability < 0.9) {
      return false;
    }
  }
  return true;
}

Future<void> setCourseLanguage(Database database, String lang) async {
  await database
      .into(database.courseProgress)
      .insertOnConflictUpdate(
        CourseProgressCompanion.insert(id: const Value(1), lang: lang),
      );
}

Future<Unit> _getCurrentUnit(
  Database database,
  CourseProgressData progress,
) async {
  return await (database.select(database.units)..where(
        (u) =>
            u.id.equals(progress.currentUnit!) & u.lang.equals(progress.lang),
      ))
      .getSingle();
}

Future<void> changeCourseLanguage(Database database, String lang) async {
  final oldProgress = await database.getOrCreateCourseProgress();

  await setCourseLanguage(database, lang);
  if (oldProgress.currentUnit == null) return;

  final oldCurrentUnit = await _getCurrentUnit(database, oldProgress);

  final newCurrentUnit =
      await (database.select(database.units)
            ..where(
              (u) =>
                  u.lang.equals(lang) &
                  u.orderId.isSmallerOrEqualValue(oldCurrentUnit.orderId),
            )
            ..orderBy([(u) => OrderingTerm.desc(u.orderId)])
            ..limit(1))
          .getSingleOrNull();
  if (newCurrentUnit == null) {
    // Invalid course -> delete current unit
    await (database.update(database.courseProgress)
          ..where((row) => row.id.equals(1)))
        .write(const CourseProgressCompanion(currentUnit: Value(null)));
    return;
  }

  await updateCurrentUnit(database, newCurrentUnit);

  final missedUnits =
      await (database.select(database.units)..where(
            (u) =>
                u.lang.equals(lang) &
                u.orderId.isSmallerOrEqualValue(oldCurrentUnit.orderId),
          ))
          .get();
  await database.customStatement("""
  DELETE FROM learnedsentence
  WHERE NOT EXISTS (
    SELECT 1
    FROM sentencetranslationlink AS link
    JOIN sentence AS translation
      ON translation.id = link.translation_id
    WHERE link.sentence_id = learnedsentence.sentence_key
      AND translation.lang = ?
  )
""");

  final newSentences = <String>{};
  final newTags = <String>{};
  for (final missedUnit in missedUnits) {
    newSentences.addAll(missedUnit.newSentences.split(","));
    newTags.addAll(missedUnit.newTags.split(","));
  }

  if (newSentences.isNotEmpty) {
    debugPrint(newSentences.toString());
    debugPrint(newTags.toString());
    await introduceSentences(database, newSentences.toList(), newTags.toList());
  }
}
