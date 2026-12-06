import 'package:rapidfuzz/rapidfuzz.dart';

sealed class PracticeQuestion {
  final List<String> usedSentences;
  final dynamic correct;

  const PracticeQuestion({required this.usedSentences, required this.correct});

  bool isCorrect(dynamic answer) => false;
}

class PracticeMultipleChoiceQuestion extends PracticeQuestion {
  final String question;
  final List<String> options;

  const PracticeMultipleChoiceQuestion({
    required this.question,
    required this.options,
    required super.correct,
    required super.usedSentences,
  });

  @override
  bool isCorrect(answer) => (answer as int) == correct;
}

class PracticeWordMissingQuestion extends PracticeQuestion {
  final String question;
  final List<String> parts;
  final bool capitalized;

  const PracticeWordMissingQuestion({
    required this.question,
    required this.parts,
    required this.capitalized,
    required super.correct,
    required super.usedSentences,
  });

  @override
  bool isCorrect(answer) {
    final answerRatio = ratio(
      ((answer as String).toLowerCase()),
      correct.toLowerCase(),
    );

    return answerRatio > 75;
  }
}

sealed class Message {
  const Message();
}

class PracticeQuestionMessage extends Message {
  final int questionId;
  final int total;
  final PracticeQuestion payload;

  const PracticeQuestionMessage({
    required this.questionId,
    required this.total,
    required this.payload,
  });
}

class PracticeFeedbackMessage extends Message {
  final int questionId;
  final bool correct;
  final dynamic correctAnswer;

  const PracticeFeedbackMessage({
    required this.questionId,
    required this.correct,
    required this.correctAnswer,
  });
}

class PracticeFinishMessage extends Message {
  final bool unitDone;
  final bool courseFinished;

  const PracticeFinishMessage({
    required this.unitDone,
    required this.courseFinished,
  });
}
