import 'dart:math';

import 'package:drift/drift.dart';
import 'package:randomness/randomness.dart';

import '../../database.dart';

Future<Sentence?> getTranslation(
  Database database,
  Sentence sentence,
  String lang,
) async {
  final query =
      database.select(database.sentences).join([
          innerJoin(
            database.sentenceTranslationLinks,
            database.sentenceTranslationLinks.translationId.equalsExp(
              database.sentences.id,
            ),
          ),
        ])
        ..where(
          database.sentenceTranslationLinks.sentenceId.equals(sentence.id) &
              database.sentences.lang.equals(lang),
        )
        ..orderBy([OrderingTerm.random()])
        ..limit(1);
  return (await query.getSingleOrNull())?.readTable(database.sentences);
}

Future<List<Sentence>> getRandomTranslations(
  Database database,
  int n,
  String lang,
  String invalidId,
) async {
  return await (database.select(database.sentences)
        ..where((row) => row.id.equals(invalidId).not() & row.lang.equals(lang))
        ..orderBy([(_) => OrderingTerm.random()])
        ..limit(n))
      .get();
}

final sentenceSplitRegex = RegExp(
  r"[A-Za-zĉĝĥĵŝŭĈĜĤĴŜŬ]"
  r"[A-Za-zĉĝĥĵŝŭĈĜĤĴŜŬ0-9\-]*"
  r"'?"
  r"|[0-9]+(?:-?an?)?",
);

List<String> splitSentence(String sentence) {
  return sentenceSplitRegex
      .allMatches(sentence)
      .map((m) => m.group(0)!)
      .toList();
}

List<({String part, int start, int end})> splitSentenceWithPositions(
  String sentence,
) {
  return sentenceSplitRegex
      .allMatches(sentence)
      .map((m) => (part: m.group(0)!, start: m.start, end: m.end))
      .toList();
}

enum QuestionType { multipleChoice, wordMissing }

Map<QuestionType, int> questionTypeWeights = {
  QuestionType.multipleChoice: 3,
  QuestionType.wordMissing: 7,
};

QuestionType randomQuestionType() {
  return weightedFromMap(questionTypeWeights);
}

const sentencesPerLesson = 10;
const optionsPerSentence = 4;

T getRandomElement<T>(List<T> list) {
  return list[Random().nextInt(list.length)];
}

(String, String) splitSentenceAtWord(String sentence, String splitter) {
  final words = <String, Set<(int, int)>>{};

  for (final match in splitSentenceWithPositions(sentence)) {
    words.putIfAbsent(match.part, () => <(int, int)>{}).add((
      match.start,
      match.end,
    ));
  }

  final (start, end) = getRandomElement(words[splitter]!.toList());

  final before = sentence.substring(0, start);
  final after = sentence.substring(end);

  return (before, after);
}
