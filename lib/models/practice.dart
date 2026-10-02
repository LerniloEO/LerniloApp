import 'course.dart';

sealed class PracticeQuestion {
  final ContentInformation contentInformation;

  const PracticeQuestion({required this.contentInformation});

  factory PracticeQuestion.fromJson(Map<String, dynamic> json) {
    final type = json["type"] as String;

    switch (type) {
      case "multiple_choice":
        return PracticeMultipleChoiceQuestion.fromJson(json);
      case "word_missing":
        return PracticeWordMissingQuestion.fromJson(json);
      default:
        throw ArgumentError("Unknown practice type: $type");
    }
  }
}

class PracticeMultipleChoiceQuestion extends PracticeQuestion {
  final String type;
  final String question;
  final List<String> options;

  const PracticeMultipleChoiceQuestion({
    required this.type,
    required this.question,
    required this.options,
    required super.contentInformation,
  });

  factory PracticeMultipleChoiceQuestion.fromJson(Map<String, dynamic> json) {
    return PracticeMultipleChoiceQuestion(
      type: json["type"] as String,
      question: json["question"] as String,
      options: List<String>.from(json["options"] as List),
      contentInformation: ContentInformation.fromJson(
        json["content_information"],
      ),
    );
  }
}

class PracticeWordMissingQuestion extends PracticeQuestion {
  final String type;
  final String question;
  final List<String> parts;
  final bool capitalized;

  const PracticeWordMissingQuestion({
    required this.type,
    required this.question,
    required this.parts,
    required this.capitalized,
    required super.contentInformation,
  });

  factory PracticeWordMissingQuestion.fromJson(Map<String, dynamic> json) {
    return PracticeWordMissingQuestion(
      type: json["type"] as String,
      question: json["question"] as String,
      parts: List<String>.from(json["text_parts"] as List),
      capitalized: json["capitalized"] as bool,
      contentInformation: ContentInformation.fromJson(
        json["content_information"],
      ),
    );
  }
}

sealed class PracticeWSMessage {
  const PracticeWSMessage();

  factory PracticeWSMessage.fromJson(Map<String, dynamic> json) {
    final type = json["type"] as String;

    switch (type) {
      case "question":
        return PracticeQuestionMessage.fromJson(json);
      case "feedback":
        return PracticeFeedbackMessage.fromJson(json);
      case "finish":
        return PracticeFinishMessage.fromJson(json);
      default:
        throw ArgumentError("Unknown message type: $type");
    }
  }
}

class PracticeQuestionMessage extends PracticeWSMessage {
  final int questionId;
  final int total;
  final PracticeQuestion payload;

  const PracticeQuestionMessage({
    required this.questionId,
    required this.total,
    required this.payload,
  });

  factory PracticeQuestionMessage.fromJson(Map<String, dynamic> json) {
    return PracticeQuestionMessage(
      questionId: json["question_id"] as int,
      total: json["total"] as int,
      payload: PracticeQuestion.fromJson(
        json["payload"] as Map<String, dynamic>,
      ),
    );
  }
}

class PracticeFeedbackMessage extends PracticeWSMessage {
  final int questionId;
  final bool correct;
  final dynamic correctAnswer;

  const PracticeFeedbackMessage({
    required this.questionId,
    required this.correct,
    required this.correctAnswer,
  });

  factory PracticeFeedbackMessage.fromJson(Map<String, dynamic> json) {
    return PracticeFeedbackMessage(
      questionId: json["question_id"] as int,
      correct: json["correct"] as bool,
      correctAnswer: json["correct_answer"],
    );
  }
}

class PracticeUnitDoneMessage extends PracticeWSMessage {
  final bool courseFinished;

  const PracticeUnitDoneMessage({required this.courseFinished});

  factory PracticeUnitDoneMessage.fromJson(Map<String, dynamic> json) {
    return PracticeUnitDoneMessage(
      courseFinished: json["course_finished"] as bool,
    );
  }
}

class PracticeFinishMessage extends PracticeWSMessage {
  final bool unitDone;
  final bool courseFinished;

  const PracticeFinishMessage({
    required this.unitDone,
    required this.courseFinished,
  });

  factory PracticeFinishMessage.fromJson(Map<String, dynamic> json) {
    return PracticeFinishMessage(
      unitDone: json["unit_done"] as bool,
      courseFinished: json["course_finished"] as bool,
    );
  }
}
