import 'package:drift/drift.dart';
import 'package:randomness/randomness.dart';

import '../../database.dart';
import '../../src/rust/api/dictionary.dart';
import '../../util.dart';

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

Future<List<DictionaryEntry>> getRandomDictionaryEntries(
  Database database,
  int n,
  String lang,
  String invalidWord,
) async {
  return await (database.select(database.dictionaryEntries)
        ..where(
          (row) => row.word.equals(invalidWord).not() & row.lang.equals(lang),
        )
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

enum QuestionType { multipleChoice, wordMissing, wordAssign, none }

Map<QuestionType, int> questionTypeWeights = {
  QuestionType.multipleChoice: 30,
  QuestionType.wordMissing: 70,
  QuestionType.wordAssign: 15,
  QuestionType.none: 0,
};

QuestionType randomQuestionType(Set<QuestionType> ignore) {
  return weightedFromMap({
    for (final entry in questionTypeWeights.entries)
      if (!ignore.contains(entry.key)) entry.key: entry.value,
  });
}

const sentencesPerLesson = 10;
const optionsPerSentence = 4;

(String, String) splitSentenceAtWord(String sentence, String splitter) {
  final words = <String, Set<(int, int)>>{};

  for (final match in splitSentenceWithPositions(sentence)) {
    words.putIfAbsent(match.part, () => <(int, int)>{}).add((
      match.start,
      match.end,
    ));
  }

  final (start, end) = getRandomElement(words[splitter]!.toList())!;

  final before = sentence.substring(0, start);
  final after = sentence.substring(end);

  return (before, after);
}

Future<DictionaryEntry?> getDictEntry(
  Database database,
  String word,
  String lang,
) async {
  final candidates = getPossibleDictionaryEntries(word: word);

  final entries =
      await (database.select(database.dictionaryEntries)..where(
            (entry) => entry.word.isIn(candidates) & entry.lang.equals(lang),
          ))
          .get();

  final wordToEntry = {for (final entry in entries) entry.word: entry};

  final winner = candidates.firstWhere(
    (e) => wordToEntry.containsKey(e),
    orElse: () => "",
  );

  if (winner == "") {
    return null;
  }

  return wordToEntry[winner];
}
