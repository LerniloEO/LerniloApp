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
