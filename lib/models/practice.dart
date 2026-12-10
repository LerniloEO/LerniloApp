import 'practice_questions.dart';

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
