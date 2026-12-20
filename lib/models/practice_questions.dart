import 'package:fsrs/fsrs.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rapidfuzz/rapidfuzz.dart';

import '../database.dart';
import '../services/poly_fsrs.dart';
import '../services/practice/study.dart';
import '../src/rust/api/disvortilo.dart';
import '../util.dart';

class QuestionBuildException implements Exception {
  const QuestionBuildException();
}

sealed class PracticeQuestion {
  final List<String> usedSentences;
  final dynamic correct;

  const PracticeQuestion({required this.usedSentences, required this.correct});

  bool isCorrect(dynamic answer) => false;

  Map<Rating, ({List<Sentence> sentences, List<String> tags})> getRatings(
    bool correct,
  ) => {};
}

class PracticeMultipleChoiceQuestion extends PracticeQuestion {
  final String question;
  final List<String> options;

  final Sentence _questionSentence;

  const PracticeMultipleChoiceQuestion({
    required this.question,
    required this.options,
    required super.correct,
    required super.usedSentences,
    required Sentence questionSentence,
  }) : _questionSentence = questionSentence;

  @override
  bool isCorrect(answer) => (answer as int) == correct;

  static Future<PracticeQuestion> build(
    Sentence sentence,
    PolyFSRS polyFSRS,
    Database database,
    Sentence translation,
    String lang,
  ) async {
    final options = await getRandomTranslations(
      database,
      optionsPerSentence,
      lang,
      sentence.id,
    );
    options.add(translation);
    options.shuffle();
    final correctIndex = options.indexOf(translation);

    return PracticeMultipleChoiceQuestion(
      question: sentence.content,
      options: options.map((o) => o.content).toList(),
      correct: correctIndex,
      usedSentences: options.map((o) => o.id).toList() + [sentence.id],
      questionSentence: translation,
    );
  }

  @override
  Map<Rating, ({List<Sentence> sentences, List<String> tags})> getRatings(
    bool correct,
  ) {
    if (correct) {
      return {
        Rating.good: (sentences: [_questionSentence], tags: []),
      };
    }
    return {
      Rating.again: (sentences: [_questionSentence], tags: []),
    };
  }
}

class PracticeWordMissingQuestion extends PracticeQuestion {
  final String question;
  final List<String> parts;
  final bool capitalized;

  final Sentence _questionSentence;
  final String _mainTag;

  const PracticeWordMissingQuestion({
    required this.question,
    required this.parts,
    required this.capitalized,
    required super.correct,
    required super.usedSentences,
    required Sentence questionSentence,
    required String mainTag,
  }) : _questionSentence = questionSentence,
       _mainTag = mainTag;

  @override
  bool isCorrect(answer) {
    final answerRatio = ratio(
      ((answer as String).toLowerCase()),
      correct.toLowerCase(),
    );

    return answerRatio > 75;
  }

  static Future<PracticeQuestion> build(
    Sentence sentence,
    PolyFSRS polyFSRS,
    Database database,
    Sentence translation,
    String lang,
  ) async {
    final weakestTag = (await polyFSRS.weakestTag(sentence, n: 1)).firstOrNull;
    if (weakestTag == null) throw QuestionBuildException();

    final weakestWords = <String>{};

    for (final word in splitSentence(sentence.content)) {
      final tags = await getTags(word: [word.toLowerCase()]);
      if (tags != null && tags.contains(weakestTag)) {
        weakestWords.add(word);
      }
    }

    if (weakestWords.isEmpty) throw QuestionBuildException();

    final splitter = getRandomElement(weakestWords.toList())!;
    final (beforeSplit, afterSplit) = splitSentenceAtWord(
      sentence.content,
      splitter,
    );

    return PracticeWordMissingQuestion(
      question: translation.content,
      parts: [beforeSplit, afterSplit],
      capitalized: splitter[0] == splitter[0].toUpperCase(),
      correct: splitter,
      usedSentences: [sentence.id, translation.id],
      questionSentence: sentence,
      mainTag: weakestTag,
    );
  }

  @override
  Map<Rating, ({List<Sentence> sentences, List<String> tags})> getRatings(
    bool correct,
  ) {
    if (correct) {
      return {
        Rating.easy: (sentences: [], tags: [_mainTag]),
        Rating.good: (sentences: [_questionSentence], tags: []),
      };
    }
    return {
      Rating.again: (sentences: [_questionSentence], tags: []),
    };
  }
}

class PracticeWordAssignQuestion extends PracticeQuestion {
  final String question;
  final List<String> options;

  final String _mainTag;

  PracticeWordAssignQuestion({
    required this.question,
    required this.options,
    required super.usedSentences,
    required super.correct,
    required String mainTag,
  }) : _mainTag = mainTag;

  @override
  bool isCorrect(answer) {
    return (answer as int) == correct;
  }

  static Future<PracticeQuestion> build(
    Sentence sentence,
    PolyFSRS polyFSRS,
    Database database,
    Sentence translation,
    String lang,
  ) async {
    final weakestTags = await polyFSRS.weakestTag(sentence, n: 10);

    for (final weakestTag in weakestTags) {
      final weakestWords = <String>{};

      for (final word in splitSentence(sentence.content)) {
        final tags = await getTags(word: [word.toLowerCase()]);
        if (tags != null && tags.contains(weakestTag)) {
          weakestWords.add(word);
        }
      }

      for (final weakestWord in weakestWords.toList()..shuffle()) {
        final candidateEntry = await getDictEntry(database, weakestWord, lang);

        if (candidateEntry != null) {
          final options = (await getRandomDictionaryEntries(
            database,
            2,
            lang,
            weakestWord,
          )).map((e) => e.translation).toList();
          options.add(candidateEntry.translation);
          options.shuffle();

          final correct = options.indexOf(candidateEntry.translation);

          return PracticeWordAssignQuestion(
            question: weakestWord,
            options: options,
            usedSentences: [],
            correct: correct,
            mainTag: weakestTag,
          );
        }
      }
    }

    throw QuestionBuildException();
  }

  @override
  Map<Rating, ({List<Sentence> sentences, List<String> tags})> getRatings(
    bool correct,
  ) {
    if (correct) {
      return {
        Rating.good: (sentences: [], tags: [_mainTag]),
      };
    }
    return {
      Rating.good: (sentences: [], tags: [_mainTag]),
    };
  }
}

class PracticeEmptyQuestion extends PracticeQuestion {
  final Sentence _sentence;

  PracticeEmptyQuestion({
    required super.usedSentences,
    required super.correct,
    required Sentence sentence,
  }) : _sentence = sentence;

  @override
  bool isCorrect(answer) => true;

  static Future<PracticeQuestion> build(
    Sentence sentence,
    PolyFSRS polyFSRS,
    Database database,
    Sentence translation,
    String lang,
  ) async {
    return PracticeEmptyQuestion(
      usedSentences: [],
      correct: null,
      sentence: sentence,
    );
  }

  @override
  Map<Rating, ({List<Sentence> sentences, List<String> tags})> getRatings(
    bool correct,
  ) {
    debugPrint(
      "No question could be build for sentence (${_sentence.id}): '${_sentence.content}'",
    );
    return {
      Rating.easy: (sentences: [_sentence], tags: []),
    };
  }
}
