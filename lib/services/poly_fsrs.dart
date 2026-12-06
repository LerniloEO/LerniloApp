import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fsrs/fsrs.dart';

import '../database.dart';

class PolyFSRS {
  final Database database;
  Scheduler? scheduler;

  PolyFSRS({required this.database, this.scheduler});

  Future<Scheduler> loadScheduler() async {
    final progress = await database.getOrCreateCourseProgress();

    if (progress.schedulerState != null) {
      scheduler = Scheduler.fromMap(jsonDecode(progress.schedulerState!));
      return scheduler!;
    }

    scheduler = Scheduler();
    return scheduler!;
  }

  Future<void> saveScheduler() async {
    if (scheduler == null) return;

    await database.getOrCreateCourseProgress();
    await (database.update(
      database.courseProgress,
    )..where((row) => row.id.equals(1))).write(
      CourseProgressCompanion(
        schedulerState: Value(jsonEncode(scheduler!.toMap())),
      ),
    );
  }

  Future<Card> loadCard(String tag) async {
    final row = await (database.select(
      database.tagCard,
    )..where((card) => card.tag.equals(tag))).getSingleOrNull();

    if (row != null) return Card.fromMap(jsonDecode(row.cardJson));

    return await Card.create();
  }

  Future<void> saveCard(String tag, Card card, {bool? isNew}) async {
    final payload = jsonEncode(card.toMap());

    await database.transaction(() async {
      final updated =
          await (database.update(
            database.tagCard,
          )..where((row) => row.tag.equals(tag))).write(
            TagCardCompanion(
              due: Value(card.due),
              cardJson: Value(payload),
              isNew: Value.absentIfNull(isNew),
            ),
          );

      if (updated == 0) {
        await database
            .into(database.tagCard)
            .insert(
              TagCardCompanion.insert(
                tag: tag,
                due: card.due,
                cardJson: payload,
                isNew: isNew ?? false,
              ),
            );
      }
    });
  }

  Future<void> registerOptions(
    List<Sentence> options,
    List<String> tags,
  ) async {
    if (options.isEmpty) return;

    final optionKeys = options.map((option) => option.id).toSet();
    final uniqueTags = tags.toSet();

    await database.transaction(() async {
      final existingCards = uniqueTags.isEmpty
          ? <TagCardData>[]
          : await (database.select(
              database.tagCard,
            )..where((card) => card.tag.isIn(uniqueTags))).get();
      final existingTags = existingCards.map((card) => card.tag).toSet();
      final newTags = uniqueTags.difference(existingTags).toList();
      final newCards = await Future.wait(newTags.map((_) => Card.create()));

      await database.batch((batch) {
        batch.insertAll(
          database.learnedSentences,
          optionKeys.map(
            (sentenceKey) =>
                LearnedSentencesCompanion.insert(sentenceKey: sentenceKey),
          ),
          mode: InsertMode.insertOrIgnore,
        );

        if (newTags.isNotEmpty) {
          batch.insertAll(
            database.tagCard,
            List.generate(
              newTags.length,
              (index) => TagCardCompanion.insert(
                tag: newTags[index],
                due: newCards[index].due,
                cardJson: jsonEncode(newCards[index].toMap()),
                isNew: true,
              ),
            ),
            mode: InsertMode.insertOrIgnore,
          );
        }
      });
    });
  }

  Future<void> markTagsAsOld() async {
    await (database.update(database.tagCard)
          ..where((row) => row.isNew.equals(false)))
        .write(TagCardCompanion(isNew: Value(true)));
  }

  Future<int> numOptions() async {
    final count = database.learnedSentences.sentenceKey.count();

    final query = database.selectOnly(database.learnedSentences)
      ..addColumns([count]);

    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  Future<List<String>> getCurrentLearningTags() async {
    final query = database.selectOnly(database.tagCard)
      ..addColumns([database.tagCard.tag])
      ..where(database.tagCard.isNew.equals(true));

    return (await query.get())
        .map((row) => row.read(database.tagCard.tag)!)
        .toList();
  }

  Future<String?> weakestTag(Sentence sentence) async {
    final query =
        database.select(database.sentenceTags).join([
            innerJoin(
              database.tagCard,
              database.tagCard.tag.equalsExp(database.sentenceTags.tag),
            ),
          ])
          ..where(database.sentenceTags.sentenceKey.equals(sentence.id))
          ..orderBy([OrderingTerm.asc(database.tagCard.due)])
          ..limit(1);

    final row = await query.getSingleOrNull();
    return row?.readTable(database.tagCard).tag;
  }

  Future<void> reviewTag(String tag, Rating rating) async {
    if (scheduler == null) {
      throw StateError("Scheduler not loaded!");
    }

    final card = await loadCard(tag);
    final result = scheduler!.reviewCard(card, rating);
    await saveCard(tag, result.card);
  }

  Future<void> polyReview(Sentence option, Rating rating) async {
    await loadScheduler();
    final tags =
        (await (database.selectOnly(database.sentenceTags)
                  ..addColumns([database.sentenceTags.tag])
                  ..where(database.sentenceTags.sentenceKey.equals(option.id)))
                .get())
            .map((row) => row.read(database.sentenceTags.tag)!)
            .toList();

    await Future.wait(tags.map((tag) => reviewTag(tag, rating)));
    await saveScheduler();
  }

  Future<List<Sentence>> getNextBest({
    Iterable<Sentence>? options,
    int n = 1,
  }) async {
    if (n <= 0) return [];

    final optionIds = options?.map((sentence) => sentence.id).toSet();
    if (optionIds != null && optionIds.isEmpty) return [];

    final sentenceTags = database.sentenceTags;
    final learnedSentences = database.learnedSentences;
    final tagCards = database.tagCard;

    final query = database.select(database.sentences).join([
      innerJoin(
        sentenceTags,
        sentenceTags.sentenceKey.equalsExp(database.sentences.id),
      ),
      innerJoin(
        learnedSentences,
        learnedSentences.sentenceKey.equalsExp(database.sentences.id),
      ),
      innerJoin(tagCards, tagCards.tag.equalsExp(sentenceTags.tag)),
    ]);

    final dueEpoch = tagCards.due.unixepoch;
    final minDue = dueEpoch.min().dartCast<double>();
    final averageDue = dueEpoch.avg();
    final averageWeight = const Constant(0.25);
    final priority = minDue + averageWeight * (averageDue - minDue);

    query
      ..groupBy([database.sentences.id])
      ..orderBy([
        OrderingTerm.asc(priority),
        OrderingTerm.desc(sentenceTags.tag.count(distinct: true)),
        OrderingTerm.asc(database.sentences.id),
      ])
      ..limit(n);

    if (optionIds != null) {
      query.where(database.sentences.id.isIn(optionIds));
    }

    final rows = await query.get();
    return rows.map((row) => row.readTable(database.sentences)).toList();
  }
}
