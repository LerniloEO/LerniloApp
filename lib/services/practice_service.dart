import 'dart:async';
import 'dart:math';

import 'package:fsrs/fsrs.dart';
import 'package:material_ui/material_ui.dart';

import '../database.dart';
import '../models/practice.dart';
import '../models/practice_questions.dart';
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
    debugPrint("Init done.");

    final progress = await database.getOrCreateCourseProgress();

    if (progress.currentUnit == null) {
      await introduceNextUnit(database);
      debugPrint("First unit introduced");
    }

    final numSentences = min(await polyFSRS.numOptions(), sentencesPerLesson);
    debugPrint("Num sentences: $numSentences");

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

      final question = await buildQuestion(
        sentence,
        polyFSRS,
        database,
        translation,
        progress.lang,
      );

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
        reviewQuestion(polyFSRS, question, isCorrect),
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

Future<PracticeQuestion> buildQuestion(
  Sentence sentence,
  PolyFSRS polyFSRS,
  Database database,
  Sentence translation,
  String lang,
) async {
  final Set<QuestionType> usedTypes = {};

  while (true) {
    late final QuestionType type;
    try {
      type = randomQuestionType(usedTypes);
    } on ArgumentError {
      break;
    }
    debugPrint(usedTypes.toString());
    debugPrint(type.toString());

    try {
      late final PracticeQuestion question;

      switch (type) {
        case QuestionType.multipleChoice:
          question = await PracticeMultipleChoiceQuestion.build(
            sentence,
            polyFSRS,
            database,
            translation,
            lang,
          );
        case QuestionType.wordMissing:
          question = await PracticeWordMissingQuestion.build(
            sentence,
            polyFSRS,
            database,
            translation,
            lang,
          );
        case QuestionType.wordAssign:
          question = await PracticeWordAssignQuestion.build(
            sentence,
            polyFSRS,
            database,
            translation,
            lang,
          );
        case QuestionType.none:
          question = await PracticeEmptyQuestion.build(
            sentence,
            polyFSRS,
            database,
            translation,
            lang,
          );
      }

      return question;
    } on QuestionBuildException {
      usedTypes.add(type);
      continue;
    }
  }

  return PracticeEmptyQuestion.build(
    sentence,
    polyFSRS,
    database,
    translation,
    lang,
  );
}

Future<void> reviewQuestion(
  PolyFSRS polyFSRS,
  PracticeQuestion question,
  bool correct,
) async {
  await polyFSRS.loadScheduler();

  final ratings = question.getRatings(correct);
  final individualTags = <String>{};

  for (final entry in ratings.entries) {
    debugPrint("Rating: ${entry.key}");
    if (entry.value.tags.isNotEmpty) {
      individualTags.addAll(entry.value.tags);
      for (final tag in entry.value.tags) {
        debugPrint("Review tag: $tag");
        await polyFSRS.reviewTag(tag, entry.key);
      }
    }

    if (entry.value.sentences.isNotEmpty) {
      for (final sentence in entry.value.sentences) {
        debugPrint("Review sentence: ${sentence.id} (no $individualTags}");
        await polyFSRS.polyReview(
          sentence,
          entry.key,
          ignoreTags: individualTags,
        );
      }
    }
  }
}
