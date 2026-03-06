import 'dart:developer';

class EmailAddressAlreadyExists implements Exception {}

class User {
  final String email;
  final String name;
  final bool isSuperuser;
  final String id;

  const User({
    required this.email,
    required this.name,
    required this.isSuperuser,
    required this.id,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'] as String,
      name: json['name'] as String,
      isSuperuser: json['is_superuser'] as bool,
      id: json['id'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'name': name,
      'is_superuser': isSuperuser,
      'id': id,
    };
  }
}

class Vocab {
  final String id;
  final String source;
  final String translation;

  Vocab({required this.id, required this.source, required this.translation});

  factory Vocab.fromJson(Map<String, dynamic> json) {
    try {
      return Vocab(
        id: json['id'] as String,
        source: json['source'] as String,
        translation: json['translation'] as String,
      );
    } catch (e) {
      log('Error parsing Vocab from JSON: $json', error: e);
      print('Error parsing Vocab from JSON: $json');
      print(
        'id: ${json['id']}, source: ${json['source']}, translation: ${json['translation']}',
      );
      rethrow;
    }
  }

  Map<String, String> toJson() {
    return {'id': id, 'source': source, 'translation': translation};
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is Vocab &&
        other.id == id &&
        other.source == source &&
        other.translation == translation;
  }

  @override
  int get hashCode {
    return Object.hash(id, source, translation);
  }
}

class VocabList {
  final String id;
  final String name;

  VocabList({required this.id, required this.name});

  factory VocabList.fromJson(
    Map<String, dynamic> json, {
    List<Map<String, dynamic>>? vocabsJson,
  }) {
    try {
      return VocabList(id: json['id'] as String, name: json['name'] as String);
    } catch (e) {
      print('Error parsing VocabList from JSON: $json');
      print('id: ${json['id']}, name: ${json['name']}');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class VocabListDetail {
  final String id;
  final String name;
  final User owner;
  final List<Vocab> vocabs;

  VocabListDetail({
    required this.id,
    required this.name,
    required this.owner,
    required this.vocabs,
  });

  factory VocabListDetail.fromJson(Map<String, dynamic> json) {
    try {
      return VocabListDetail(
        id: json['id'] as String,
        name: json['name'] as String,
        owner: User.fromJson(json['owner'] as Map<String, dynamic>),
        vocabs: (json['items'] as List<dynamic>)
            .map((e) => Vocab.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    } catch (e) {
      print('Error parsing VocabListDetail from JSON: $json');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'owner': owner.toJson(),
      'items': vocabs.map((e) => e.toJson()).toList(),
    };
  }
}

abstract class PracticeType {
  final String type;

  const PracticeType({required this.type});

  factory PracticeType.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String;
    switch (type) {
      case 'multiple_choice':
        return MultipleChoice.fromJson(json);
      default:
        throw UnimplementedError('Unknown practice type: $type');
    }
  }

  Map<String, dynamic> toJson();
}

class MultipleChoice extends PracticeType {
  final List<String> options;
  final int correctIndex;
  final String title;

  const MultipleChoice({
    required this.options,
    required this.correctIndex,
    required this.title,
  }) : super(type: 'multiple_choice');

  factory MultipleChoice.fromJson(Map<String, dynamic> json) {
    return MultipleChoice(
      options: (json['options'] as List<dynamic>).cast<String>(),
      correctIndex: json['correct_index'] as int,
      title: json['title'] as String,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'options': options,
      'correct_index': correctIndex,
      'title': title,
    };
  }
}

enum Rating {
  incorrect(0),
  partial(1),
  correct(2);

  final int value;

  const Rating(this.value);

  factory Rating.fromInt(int value) {
    return Rating.values.firstWhere(
      (r) => r.value == value,
      orElse: () => Rating.incorrect,
    );
  }
}
