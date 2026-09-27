class EmailAddressAlreadyExists implements Exception {}

class InvalidEmailAddress implements Exception {}

class User {
  final String email;
  final String name;
  final bool isSuperuser;
  final String id;
  final String lang;

  const User({
    required this.email,
    required this.name,
    required this.isSuperuser,
    required this.id,
    required this.lang,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json["email"] as String,
      name: json["name"] as String,
      isSuperuser: json["is_superuser"] as bool,
      id: json["id"] as String,
      lang: json["lang"] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "name": name,
      "is_superuser": isSuperuser,
      "id": id,
      "lang": lang,
    };
  }
}

class Translation {
  final String id;
  final String content;
  final String author;
  final String lang;

  const Translation({
    required this.id,
    required this.content,
    required this.author,
    required this.lang,
  });

  factory Translation.fromJson(Map<String, dynamic> json) {
    return Translation(
      id: json["id"] as String,
      content: json["content"] as String,
      author: json["author"] as String,
      lang: json["lang"] as String,
    );
  }
}

class Sentence {
  final String id;
  final String content;
  final String author;
  final List<Translation> translations;

  const Sentence({
    required this.id,
    required this.content,
    required this.author,
    required this.translations,
  });

  factory Sentence.fromJson(Map<String, dynamic> json) {
    return Sentence(
      id: json["id"] as String,
      content: json["content"] as String,
      author: json["author"] as String,
      translations: List<Translation>.from(
        (json["translations"] as List)
            .map((e) => Translation.fromJson(e))
            .toList(),
      ),
    );
  }
}

class ContentInformationDetailed {
  final List<Sentence> sentences;
  final List<Translation> translations;

  const ContentInformationDetailed({
    required this.sentences,
    required this.translations,
  });

  factory ContentInformationDetailed.fromJson(Map<String, dynamic> json) {
    return ContentInformationDetailed(
      sentences: List<Sentence>.from(
        (json["sentences"] as List).map((e) => Sentence.fromJson(e)),
      ),
      translations: List<Translation>.from(
        (json["translations"] as List).map((e) => Translation.fromJson(e)),
      ),
    );
  }
}

class ContentInformation {
  final List<String> sentenceIds;
  final List<String> translationIds;

  const ContentInformation({
    required this.sentenceIds,
    required this.translationIds,
  });

  factory ContentInformation.fromJson(Map<String, dynamic> json) {
    return ContentInformation(
      sentenceIds: List<String>.from(json["sentence_ids"] as List),
      translationIds: List<String>.from(json["translation_ids"] as List),
    );
  }
}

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
      case "unit_done":
        return PracticeUnitDoneMessage.fromJson(json);
      case "finish":
        return PracticeFinishMessage();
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
  const PracticeFinishMessage();
}

class Language {
  final String id;
  final String name;

  Language({required this.id, required this.name});

  factory Language.fromJson(Map<String, dynamic> json) {
    return Language(id: json["id"] as String, name: json["name"] as String);
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class Unit {
  final int orderId;
  final String name;
  final String id;
  final List<String> exampleSentences;

  const Unit({
    required this.orderId,
    required this.name,
    required this.id,
    required this.exampleSentences,
  });

  factory Unit.fromJson(Map<String, dynamic> json) {
    return Unit(
      orderId: json["order_id"] as int,
      name: json["name"] as String,
      id: json["id"] as String,
      exampleSentences: List<String>.from(json["example_sentences"] as List),
    );
  }
}

class Course {
  final List<Unit> units;
  final String currentUnit;

  const Course({required this.units, required this.currentUnit});

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      units: List<Unit>.from(
        (json["units"] as List).map((e) => Unit.fromJson(e)).toList(),
      ),
      currentUnit: json["current_unit"] as String,
    );
  }
}
