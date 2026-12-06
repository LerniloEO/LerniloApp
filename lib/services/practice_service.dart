import 'dart:async';
import 'dart:math';

import 'package:fsrs/fsrs.dart';

import '../database.dart';
import '../models/practice.dart';
import '../src/rust/api/disvortilo.dart';
import '../util.dart';
import 'poly_fsrs.dart';
import 'practice/progress.dart';
import 'practice/study.dart';

class PracticeService {
  const PracticeService();

  Future<void> run(
    Database database, {
    required FutureOr<dynamic> Function(PracticeQuestion question)
    answerForQuestion,
    void Function(PracticeQuestionMessage message)? onQuestion,
    FutureOr<void> Function(PracticeFeedbackMessage message)? onFeedback,
    void Function(PracticeFinishMessage message)? onFinished,
  }) async {
    final polyFSRS = PolyFSRS(database: database);
    print("Init done.");

    final progress = await database.getOrCreateCourseProgress();

    if (progress.currentUnit == null) {
      await introduceNextUnit(database);
      print("First unit introduced");
    }

    final numSentences = min(await polyFSRS.numOptions(), sentencesPerLesson);
    print("Num sentences: $numSentences");

    final practiceSentences = await polyFSRS.getNextBest(n: numSentences);
    practiceSentences.shuffle();
    for (final (i, sentence) in practiceSentences.indexed) {
      final translation = await getTranslation(
        database,
        sentence,
        progress.lang,
      );

      if (translation == null) {
        await polyFSRS.polyReview(sentence, Rating.easy);
        continue;
      }

      final questionType = randomQuestionType();

      late final PracticeQuestion question;

      switch (questionType) {
        case QuestionType.multipleChoice:
          {
            final options = await getRandomTranslations(
              database,
              optionsPerSentence,
              progress.lang,
              sentence.id,
            );
            options.add(translation);
            options.shuffle();
            final correctIndex = options.indexOf(translation);

            question = PracticeMultipleChoiceQuestion(
              question: sentence.content,
              options: options.map((o) => o.content).toList(),
              correct: correctIndex,
              usedSentences: options.map((o) => o.id).toList() + [sentence.id],
            );
          }
        case QuestionType.wordMissing:
          {
            final weakestTag = await polyFSRS.weakestTag(sentence);
            final weakestWords = <String>{};

            for (final word in splitSentence(sentence.content)) {
              final tags = await getTags(word: [word.toLowerCase()]);
              if (tags != null && tags.contains(weakestTag)) {
                weakestWords.add(word);
              }
            }

            final splitter = getRandomElement(weakestWords.toList());
            final (beforeSplit, afterSplit) = splitSentenceAtWord(
              sentence.content,
              splitter,
            );

            question = PracticeWordMissingQuestion(
              question: translation.content,
              parts: [beforeSplit, afterSplit],
              capitalized: splitter[0] == splitter[0].toUpperCase(),
              correct: splitter,
              usedSentences: [sentence.id, translation.id],
            );
          }
      }

      final message = PracticeQuestionMessage(
        questionId: i,
        total: numSentences,
        payload: question,
      );
      onQuestion?.call(message);

      final answer = await answerForQuestion(message.payload);
      final isCorrect = message.payload.isCorrect(answer);
      await Future.wait<void>([
        (() async {
          await onFeedback?.call(
            PracticeFeedbackMessage(
              questionId: message.questionId,
              correct: isCorrect,
              correctAnswer: message.payload.correct,
            ),
          );
        })(),
        polyFSRS.polyReview(sentence, isCorrect ? Rating.hard : Rating.again),
      ]);
    }

    final nextUnit = await shouldIntroduceNextUnit(database);
    late final bool courseFinished;
    if (nextUnit) {
      courseFinished = await introduceNextUnit(database);
    } else {
      courseFinished = false;
    }

    onFinished?.call(
      PracticeFinishMessage(unitDone: nextUnit, courseFinished: courseFinished),
    );
  }
}
