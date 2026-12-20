// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SentencesTable extends Sentences
    with TableInfo<$SentencesTable, Sentence> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SentencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant("epo"),
  );
  @override
  List<GeneratedColumn> get $columns => [id, content, author, lang];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sentence';
  @override
  VerificationContext validateIntegrity(
    Insertable<Sentence> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    } else if (isInserting) {
      context.missing(_authorMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Sentence map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sentence(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
    );
  }

  @override
  $SentencesTable createAlias(String alias) {
    return $SentencesTable(attachedDatabase, alias);
  }
}

class Sentence extends DataClass implements Insertable<Sentence> {
  final String id;
  final String content;
  final String author;
  final String lang;
  const Sentence({
    required this.id,
    required this.content,
    required this.author,
    required this.lang,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['content'] = Variable<String>(content);
    map['author'] = Variable<String>(author);
    map['lang'] = Variable<String>(lang);
    return map;
  }

  SentencesCompanion toCompanion(bool nullToAbsent) {
    return SentencesCompanion(
      id: Value(id),
      content: Value(content),
      author: Value(author),
      lang: Value(lang),
    );
  }

  factory Sentence.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sentence(
      id: serializer.fromJson<String>(json['id']),
      content: serializer.fromJson<String>(json['content']),
      author: serializer.fromJson<String>(json['author']),
      lang: serializer.fromJson<String>(json['lang']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'content': serializer.toJson<String>(content),
      'author': serializer.toJson<String>(author),
      'lang': serializer.toJson<String>(lang),
    };
  }

  Sentence copyWith({
    String? id,
    String? content,
    String? author,
    String? lang,
  }) => Sentence(
    id: id ?? this.id,
    content: content ?? this.content,
    author: author ?? this.author,
    lang: lang ?? this.lang,
  );
  Sentence copyWithCompanion(SentencesCompanion data) {
    return Sentence(
      id: data.id.present ? data.id.value : this.id,
      content: data.content.present ? data.content.value : this.content,
      author: data.author.present ? data.author.value : this.author,
      lang: data.lang.present ? data.lang.value : this.lang,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sentence(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('author: $author, ')
          ..write('lang: $lang')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, content, author, lang);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sentence &&
          other.id == this.id &&
          other.content == this.content &&
          other.author == this.author &&
          other.lang == this.lang);
}

class SentencesCompanion extends UpdateCompanion<Sentence> {
  final Value<String> id;
  final Value<String> content;
  final Value<String> author;
  final Value<String> lang;
  final Value<int> rowid;
  const SentencesCompanion({
    this.id = const Value.absent(),
    this.content = const Value.absent(),
    this.author = const Value.absent(),
    this.lang = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SentencesCompanion.insert({
    required String id,
    required String content,
    required String author,
    this.lang = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       content = Value(content),
       author = Value(author);
  static Insertable<Sentence> custom({
    Expression<String>? id,
    Expression<String>? content,
    Expression<String>? author,
    Expression<String>? lang,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (content != null) 'content': content,
      if (author != null) 'author': author,
      if (lang != null) 'lang': lang,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SentencesCompanion copyWith({
    Value<String>? id,
    Value<String>? content,
    Value<String>? author,
    Value<String>? lang,
    Value<int>? rowid,
  }) {
    return SentencesCompanion(
      id: id ?? this.id,
      content: content ?? this.content,
      author: author ?? this.author,
      lang: lang ?? this.lang,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SentencesCompanion(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('author: $author, ')
          ..write('lang: $lang, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SentenceTagsTable extends SentenceTags
    with TableInfo<$SentenceTagsTable, SentenceTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SentenceTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sentenceKeyMeta = const VerificationMeta(
    'sentenceKey',
  );
  @override
  late final GeneratedColumn<String> sentenceKey = GeneratedColumn<String>(
    'sentence_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sentence (id)',
    ),
  );
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [sentenceKey, tag];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sentencetag';
  @override
  VerificationContext validateIntegrity(
    Insertable<SentenceTag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sentence_key')) {
      context.handle(
        _sentenceKeyMeta,
        sentenceKey.isAcceptableOrUnknown(
          data['sentence_key']!,
          _sentenceKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sentenceKeyMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sentenceKey, tag};
  @override
  SentenceTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SentenceTag(
      sentenceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sentence_key'],
      )!,
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      )!,
    );
  }

  @override
  $SentenceTagsTable createAlias(String alias) {
    return $SentenceTagsTable(attachedDatabase, alias);
  }
}

class SentenceTag extends DataClass implements Insertable<SentenceTag> {
  final String sentenceKey;
  final String tag;
  const SentenceTag({required this.sentenceKey, required this.tag});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sentence_key'] = Variable<String>(sentenceKey);
    map['tag'] = Variable<String>(tag);
    return map;
  }

  SentenceTagsCompanion toCompanion(bool nullToAbsent) {
    return SentenceTagsCompanion(
      sentenceKey: Value(sentenceKey),
      tag: Value(tag),
    );
  }

  factory SentenceTag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SentenceTag(
      sentenceKey: serializer.fromJson<String>(json['sentenceKey']),
      tag: serializer.fromJson<String>(json['tag']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sentenceKey': serializer.toJson<String>(sentenceKey),
      'tag': serializer.toJson<String>(tag),
    };
  }

  SentenceTag copyWith({String? sentenceKey, String? tag}) => SentenceTag(
    sentenceKey: sentenceKey ?? this.sentenceKey,
    tag: tag ?? this.tag,
  );
  SentenceTag copyWithCompanion(SentenceTagsCompanion data) {
    return SentenceTag(
      sentenceKey: data.sentenceKey.present
          ? data.sentenceKey.value
          : this.sentenceKey,
      tag: data.tag.present ? data.tag.value : this.tag,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SentenceTag(')
          ..write('sentenceKey: $sentenceKey, ')
          ..write('tag: $tag')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sentenceKey, tag);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SentenceTag &&
          other.sentenceKey == this.sentenceKey &&
          other.tag == this.tag);
}

class SentenceTagsCompanion extends UpdateCompanion<SentenceTag> {
  final Value<String> sentenceKey;
  final Value<String> tag;
  final Value<int> rowid;
  const SentenceTagsCompanion({
    this.sentenceKey = const Value.absent(),
    this.tag = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SentenceTagsCompanion.insert({
    required String sentenceKey,
    required String tag,
    this.rowid = const Value.absent(),
  }) : sentenceKey = Value(sentenceKey),
       tag = Value(tag);
  static Insertable<SentenceTag> custom({
    Expression<String>? sentenceKey,
    Expression<String>? tag,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sentenceKey != null) 'sentence_key': sentenceKey,
      if (tag != null) 'tag': tag,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SentenceTagsCompanion copyWith({
    Value<String>? sentenceKey,
    Value<String>? tag,
    Value<int>? rowid,
  }) {
    return SentenceTagsCompanion(
      sentenceKey: sentenceKey ?? this.sentenceKey,
      tag: tag ?? this.tag,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sentenceKey.present) {
      map['sentence_key'] = Variable<String>(sentenceKey.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SentenceTagsCompanion(')
          ..write('sentenceKey: $sentenceKey, ')
          ..write('tag: $tag, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SentenceTranslationLinksTable extends SentenceTranslationLinks
    with TableInfo<$SentenceTranslationLinksTable, SentenceTranslationLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SentenceTranslationLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sentenceIdMeta = const VerificationMeta(
    'sentenceId',
  );
  @override
  late final GeneratedColumn<String> sentenceId = GeneratedColumn<String>(
    'sentence_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sentence (id)',
    ),
  );
  static const VerificationMeta _translationIdMeta = const VerificationMeta(
    'translationId',
  );
  @override
  late final GeneratedColumn<String> translationId = GeneratedColumn<String>(
    'translation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sentence (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [sentenceId, translationId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sentencetranslationlink';
  @override
  VerificationContext validateIntegrity(
    Insertable<SentenceTranslationLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sentence_id')) {
      context.handle(
        _sentenceIdMeta,
        sentenceId.isAcceptableOrUnknown(data['sentence_id']!, _sentenceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sentenceIdMeta);
    }
    if (data.containsKey('translation_id')) {
      context.handle(
        _translationIdMeta,
        translationId.isAcceptableOrUnknown(
          data['translation_id']!,
          _translationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_translationIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sentenceId, translationId};
  @override
  SentenceTranslationLink map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SentenceTranslationLink(
      sentenceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sentence_id'],
      )!,
      translationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_id'],
      )!,
    );
  }

  @override
  $SentenceTranslationLinksTable createAlias(String alias) {
    return $SentenceTranslationLinksTable(attachedDatabase, alias);
  }
}

class SentenceTranslationLink extends DataClass
    implements Insertable<SentenceTranslationLink> {
  final String sentenceId;
  final String translationId;
  const SentenceTranslationLink({
    required this.sentenceId,
    required this.translationId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sentence_id'] = Variable<String>(sentenceId);
    map['translation_id'] = Variable<String>(translationId);
    return map;
  }

  SentenceTranslationLinksCompanion toCompanion(bool nullToAbsent) {
    return SentenceTranslationLinksCompanion(
      sentenceId: Value(sentenceId),
      translationId: Value(translationId),
    );
  }

  factory SentenceTranslationLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SentenceTranslationLink(
      sentenceId: serializer.fromJson<String>(json['sentenceId']),
      translationId: serializer.fromJson<String>(json['translationId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sentenceId': serializer.toJson<String>(sentenceId),
      'translationId': serializer.toJson<String>(translationId),
    };
  }

  SentenceTranslationLink copyWith({
    String? sentenceId,
    String? translationId,
  }) => SentenceTranslationLink(
    sentenceId: sentenceId ?? this.sentenceId,
    translationId: translationId ?? this.translationId,
  );
  SentenceTranslationLink copyWithCompanion(
    SentenceTranslationLinksCompanion data,
  ) {
    return SentenceTranslationLink(
      sentenceId: data.sentenceId.present
          ? data.sentenceId.value
          : this.sentenceId,
      translationId: data.translationId.present
          ? data.translationId.value
          : this.translationId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SentenceTranslationLink(')
          ..write('sentenceId: $sentenceId, ')
          ..write('translationId: $translationId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sentenceId, translationId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SentenceTranslationLink &&
          other.sentenceId == this.sentenceId &&
          other.translationId == this.translationId);
}

class SentenceTranslationLinksCompanion
    extends UpdateCompanion<SentenceTranslationLink> {
  final Value<String> sentenceId;
  final Value<String> translationId;
  final Value<int> rowid;
  const SentenceTranslationLinksCompanion({
    this.sentenceId = const Value.absent(),
    this.translationId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SentenceTranslationLinksCompanion.insert({
    required String sentenceId,
    required String translationId,
    this.rowid = const Value.absent(),
  }) : sentenceId = Value(sentenceId),
       translationId = Value(translationId);
  static Insertable<SentenceTranslationLink> custom({
    Expression<String>? sentenceId,
    Expression<String>? translationId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sentenceId != null) 'sentence_id': sentenceId,
      if (translationId != null) 'translation_id': translationId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SentenceTranslationLinksCompanion copyWith({
    Value<String>? sentenceId,
    Value<String>? translationId,
    Value<int>? rowid,
  }) {
    return SentenceTranslationLinksCompanion(
      sentenceId: sentenceId ?? this.sentenceId,
      translationId: translationId ?? this.translationId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sentenceId.present) {
      map['sentence_id'] = Variable<String>(sentenceId.value);
    }
    if (translationId.present) {
      map['translation_id'] = Variable<String>(translationId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SentenceTranslationLinksCompanion(')
          ..write('sentenceId: $sentenceId, ')
          ..write('translationId: $translationId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SupportedLanguagesTable extends SupportedLanguages
    with TableInfo<$SupportedLanguagesTable, SupportedLanguage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SupportedLanguagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<String> version = GeneratedColumn<String>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, version];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supportedlanguage';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupportedLanguage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SupportedLanguage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupportedLanguage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version'],
      )!,
    );
  }

  @override
  $SupportedLanguagesTable createAlias(String alias) {
    return $SupportedLanguagesTable(attachedDatabase, alias);
  }
}

class SupportedLanguage extends DataClass
    implements Insertable<SupportedLanguage> {
  final String id;
  final String name;
  final String version;
  const SupportedLanguage({
    required this.id,
    required this.name,
    required this.version,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['version'] = Variable<String>(version);
    return map;
  }

  SupportedLanguagesCompanion toCompanion(bool nullToAbsent) {
    return SupportedLanguagesCompanion(
      id: Value(id),
      name: Value(name),
      version: Value(version),
    );
  }

  factory SupportedLanguage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupportedLanguage(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      version: serializer.fromJson<String>(json['version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'version': serializer.toJson<String>(version),
    };
  }

  SupportedLanguage copyWith({String? id, String? name, String? version}) =>
      SupportedLanguage(
        id: id ?? this.id,
        name: name ?? this.name,
        version: version ?? this.version,
      );
  SupportedLanguage copyWithCompanion(SupportedLanguagesCompanion data) {
    return SupportedLanguage(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      version: data.version.present ? data.version.value : this.version,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupportedLanguage(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, version);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupportedLanguage &&
          other.id == this.id &&
          other.name == this.name &&
          other.version == this.version);
}

class SupportedLanguagesCompanion extends UpdateCompanion<SupportedLanguage> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> version;
  final Value<int> rowid;
  const SupportedLanguagesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SupportedLanguagesCompanion.insert({
    required String id,
    required String name,
    required String version,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       version = Value(version);
  static Insertable<SupportedLanguage> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? version,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (version != null) 'version': version,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SupportedLanguagesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? version,
    Value<int>? rowid,
  }) {
    return SupportedLanguagesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      version: version ?? this.version,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SupportedLanguagesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('version: $version, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UnitsTable extends Units with TableInfo<$UnitsTable, Unit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UnitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<int> orderId = GeneratedColumn<int>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES supportedlanguage (id)',
    ),
  );
  static const VerificationMeta _newTagsMeta = const VerificationMeta(
    'newTags',
  );
  @override
  late final GeneratedColumn<String> newTags = GeneratedColumn<String>(
    'new_tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newSentencesMeta = const VerificationMeta(
    'newSentences',
  );
  @override
  late final GeneratedColumn<String> newSentences = GeneratedColumn<String>(
    'new_sentences',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exampleSentencesMeta = const VerificationMeta(
    'exampleSentences',
  );
  @override
  late final GeneratedColumn<String> exampleSentences = GeneratedColumn<String>(
    'example_sentences',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    orderId,
    name,
    id,
    lang,
    newTags,
    newSentences,
    exampleSentences,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'unit';
  @override
  VerificationContext validateIntegrity(
    Insertable<Unit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('new_tags')) {
      context.handle(
        _newTagsMeta,
        newTags.isAcceptableOrUnknown(data['new_tags']!, _newTagsMeta),
      );
    } else if (isInserting) {
      context.missing(_newTagsMeta);
    }
    if (data.containsKey('new_sentences')) {
      context.handle(
        _newSentencesMeta,
        newSentences.isAcceptableOrUnknown(
          data['new_sentences']!,
          _newSentencesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_newSentencesMeta);
    }
    if (data.containsKey('example_sentences')) {
      context.handle(
        _exampleSentencesMeta,
        exampleSentences.isAcceptableOrUnknown(
          data['example_sentences']!,
          _exampleSentencesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exampleSentencesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id, lang};
  @override
  Unit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Unit(
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      newTags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_tags'],
      )!,
      newSentences: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_sentences'],
      )!,
      exampleSentences: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}example_sentences'],
      )!,
    );
  }

  @override
  $UnitsTable createAlias(String alias) {
    return $UnitsTable(attachedDatabase, alias);
  }
}

class Unit extends DataClass implements Insertable<Unit> {
  final int orderId;
  final String name;
  final String id;
  final String lang;
  final String newTags;
  final String newSentences;
  final String exampleSentences;
  const Unit({
    required this.orderId,
    required this.name,
    required this.id,
    required this.lang,
    required this.newTags,
    required this.newSentences,
    required this.exampleSentences,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['order_id'] = Variable<int>(orderId);
    map['name'] = Variable<String>(name);
    map['id'] = Variable<String>(id);
    map['lang'] = Variable<String>(lang);
    map['new_tags'] = Variable<String>(newTags);
    map['new_sentences'] = Variable<String>(newSentences);
    map['example_sentences'] = Variable<String>(exampleSentences);
    return map;
  }

  UnitsCompanion toCompanion(bool nullToAbsent) {
    return UnitsCompanion(
      orderId: Value(orderId),
      name: Value(name),
      id: Value(id),
      lang: Value(lang),
      newTags: Value(newTags),
      newSentences: Value(newSentences),
      exampleSentences: Value(exampleSentences),
    );
  }

  factory Unit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Unit(
      orderId: serializer.fromJson<int>(json['orderId']),
      name: serializer.fromJson<String>(json['name']),
      id: serializer.fromJson<String>(json['id']),
      lang: serializer.fromJson<String>(json['lang']),
      newTags: serializer.fromJson<String>(json['newTags']),
      newSentences: serializer.fromJson<String>(json['newSentences']),
      exampleSentences: serializer.fromJson<String>(json['exampleSentences']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'orderId': serializer.toJson<int>(orderId),
      'name': serializer.toJson<String>(name),
      'id': serializer.toJson<String>(id),
      'lang': serializer.toJson<String>(lang),
      'newTags': serializer.toJson<String>(newTags),
      'newSentences': serializer.toJson<String>(newSentences),
      'exampleSentences': serializer.toJson<String>(exampleSentences),
    };
  }

  Unit copyWith({
    int? orderId,
    String? name,
    String? id,
    String? lang,
    String? newTags,
    String? newSentences,
    String? exampleSentences,
  }) => Unit(
    orderId: orderId ?? this.orderId,
    name: name ?? this.name,
    id: id ?? this.id,
    lang: lang ?? this.lang,
    newTags: newTags ?? this.newTags,
    newSentences: newSentences ?? this.newSentences,
    exampleSentences: exampleSentences ?? this.exampleSentences,
  );
  Unit copyWithCompanion(UnitsCompanion data) {
    return Unit(
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      name: data.name.present ? data.name.value : this.name,
      id: data.id.present ? data.id.value : this.id,
      lang: data.lang.present ? data.lang.value : this.lang,
      newTags: data.newTags.present ? data.newTags.value : this.newTags,
      newSentences: data.newSentences.present
          ? data.newSentences.value
          : this.newSentences,
      exampleSentences: data.exampleSentences.present
          ? data.exampleSentences.value
          : this.exampleSentences,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Unit(')
          ..write('orderId: $orderId, ')
          ..write('name: $name, ')
          ..write('id: $id, ')
          ..write('lang: $lang, ')
          ..write('newTags: $newTags, ')
          ..write('newSentences: $newSentences, ')
          ..write('exampleSentences: $exampleSentences')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    orderId,
    name,
    id,
    lang,
    newTags,
    newSentences,
    exampleSentences,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Unit &&
          other.orderId == this.orderId &&
          other.name == this.name &&
          other.id == this.id &&
          other.lang == this.lang &&
          other.newTags == this.newTags &&
          other.newSentences == this.newSentences &&
          other.exampleSentences == this.exampleSentences);
}

class UnitsCompanion extends UpdateCompanion<Unit> {
  final Value<int> orderId;
  final Value<String> name;
  final Value<String> id;
  final Value<String> lang;
  final Value<String> newTags;
  final Value<String> newSentences;
  final Value<String> exampleSentences;
  final Value<int> rowid;
  const UnitsCompanion({
    this.orderId = const Value.absent(),
    this.name = const Value.absent(),
    this.id = const Value.absent(),
    this.lang = const Value.absent(),
    this.newTags = const Value.absent(),
    this.newSentences = const Value.absent(),
    this.exampleSentences = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UnitsCompanion.insert({
    required int orderId,
    required String name,
    required String id,
    required String lang,
    required String newTags,
    required String newSentences,
    required String exampleSentences,
    this.rowid = const Value.absent(),
  }) : orderId = Value(orderId),
       name = Value(name),
       id = Value(id),
       lang = Value(lang),
       newTags = Value(newTags),
       newSentences = Value(newSentences),
       exampleSentences = Value(exampleSentences);
  static Insertable<Unit> custom({
    Expression<int>? orderId,
    Expression<String>? name,
    Expression<String>? id,
    Expression<String>? lang,
    Expression<String>? newTags,
    Expression<String>? newSentences,
    Expression<String>? exampleSentences,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (orderId != null) 'order_id': orderId,
      if (name != null) 'name': name,
      if (id != null) 'id': id,
      if (lang != null) 'lang': lang,
      if (newTags != null) 'new_tags': newTags,
      if (newSentences != null) 'new_sentences': newSentences,
      if (exampleSentences != null) 'example_sentences': exampleSentences,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UnitsCompanion copyWith({
    Value<int>? orderId,
    Value<String>? name,
    Value<String>? id,
    Value<String>? lang,
    Value<String>? newTags,
    Value<String>? newSentences,
    Value<String>? exampleSentences,
    Value<int>? rowid,
  }) {
    return UnitsCompanion(
      orderId: orderId ?? this.orderId,
      name: name ?? this.name,
      id: id ?? this.id,
      lang: lang ?? this.lang,
      newTags: newTags ?? this.newTags,
      newSentences: newSentences ?? this.newSentences,
      exampleSentences: exampleSentences ?? this.exampleSentences,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (orderId.present) {
      map['order_id'] = Variable<int>(orderId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (newTags.present) {
      map['new_tags'] = Variable<String>(newTags.value);
    }
    if (newSentences.present) {
      map['new_sentences'] = Variable<String>(newSentences.value);
    }
    if (exampleSentences.present) {
      map['example_sentences'] = Variable<String>(exampleSentences.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnitsCompanion(')
          ..write('orderId: $orderId, ')
          ..write('name: $name, ')
          ..write('id: $id, ')
          ..write('lang: $lang, ')
          ..write('newTags: $newTags, ')
          ..write('newSentences: $newSentences, ')
          ..write('exampleSentences: $exampleSentences, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CourseProgressTable extends CourseProgress
    with TableInfo<$CourseProgressTable, CourseProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    check: () => const CustomExpression<bool>("id = 1"),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES supportedlanguage (id)',
    ),
  );
  static const VerificationMeta _currentUnitMeta = const VerificationMeta(
    'currentUnit',
  );
  @override
  late final GeneratedColumn<String> currentUnit = GeneratedColumn<String>(
    'current_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES unit (id)',
    ),
  );
  static const VerificationMeta _schedulerStateMeta = const VerificationMeta(
    'schedulerState',
  );
  @override
  late final GeneratedColumn<String> schedulerState = GeneratedColumn<String>(
    'scheduler_state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, lang, currentUnit, schedulerState];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'courseprogress';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('current_unit')) {
      context.handle(
        _currentUnitMeta,
        currentUnit.isAcceptableOrUnknown(
          data['current_unit']!,
          _currentUnitMeta,
        ),
      );
    }
    if (data.containsKey('scheduler_state')) {
      context.handle(
        _schedulerStateMeta,
        schedulerState.isAcceptableOrUnknown(
          data['scheduler_state']!,
          _schedulerStateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseProgressData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      currentUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_unit'],
      ),
      schedulerState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scheduler_state'],
      ),
    );
  }

  @override
  $CourseProgressTable createAlias(String alias) {
    return $CourseProgressTable(attachedDatabase, alias);
  }
}

class CourseProgressData extends DataClass
    implements Insertable<CourseProgressData> {
  final int id;
  final String lang;
  final String? currentUnit;
  final String? schedulerState;
  const CourseProgressData({
    required this.id,
    required this.lang,
    this.currentUnit,
    this.schedulerState,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['lang'] = Variable<String>(lang);
    if (!nullToAbsent || currentUnit != null) {
      map['current_unit'] = Variable<String>(currentUnit);
    }
    if (!nullToAbsent || schedulerState != null) {
      map['scheduler_state'] = Variable<String>(schedulerState);
    }
    return map;
  }

  CourseProgressCompanion toCompanion(bool nullToAbsent) {
    return CourseProgressCompanion(
      id: Value(id),
      lang: Value(lang),
      currentUnit: currentUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(currentUnit),
      schedulerState: schedulerState == null && nullToAbsent
          ? const Value.absent()
          : Value(schedulerState),
    );
  }

  factory CourseProgressData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseProgressData(
      id: serializer.fromJson<int>(json['id']),
      lang: serializer.fromJson<String>(json['lang']),
      currentUnit: serializer.fromJson<String?>(json['currentUnit']),
      schedulerState: serializer.fromJson<String?>(json['schedulerState']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lang': serializer.toJson<String>(lang),
      'currentUnit': serializer.toJson<String?>(currentUnit),
      'schedulerState': serializer.toJson<String?>(schedulerState),
    };
  }

  CourseProgressData copyWith({
    int? id,
    String? lang,
    Value<String?> currentUnit = const Value.absent(),
    Value<String?> schedulerState = const Value.absent(),
  }) => CourseProgressData(
    id: id ?? this.id,
    lang: lang ?? this.lang,
    currentUnit: currentUnit.present ? currentUnit.value : this.currentUnit,
    schedulerState: schedulerState.present
        ? schedulerState.value
        : this.schedulerState,
  );
  CourseProgressData copyWithCompanion(CourseProgressCompanion data) {
    return CourseProgressData(
      id: data.id.present ? data.id.value : this.id,
      lang: data.lang.present ? data.lang.value : this.lang,
      currentUnit: data.currentUnit.present
          ? data.currentUnit.value
          : this.currentUnit,
      schedulerState: data.schedulerState.present
          ? data.schedulerState.value
          : this.schedulerState,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseProgressData(')
          ..write('id: $id, ')
          ..write('lang: $lang, ')
          ..write('currentUnit: $currentUnit, ')
          ..write('schedulerState: $schedulerState')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, lang, currentUnit, schedulerState);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseProgressData &&
          other.id == this.id &&
          other.lang == this.lang &&
          other.currentUnit == this.currentUnit &&
          other.schedulerState == this.schedulerState);
}

class CourseProgressCompanion extends UpdateCompanion<CourseProgressData> {
  final Value<int> id;
  final Value<String> lang;
  final Value<String?> currentUnit;
  final Value<String?> schedulerState;
  const CourseProgressCompanion({
    this.id = const Value.absent(),
    this.lang = const Value.absent(),
    this.currentUnit = const Value.absent(),
    this.schedulerState = const Value.absent(),
  });
  CourseProgressCompanion.insert({
    this.id = const Value.absent(),
    required String lang,
    this.currentUnit = const Value.absent(),
    this.schedulerState = const Value.absent(),
  }) : lang = Value(lang);
  static Insertable<CourseProgressData> custom({
    Expression<int>? id,
    Expression<String>? lang,
    Expression<String>? currentUnit,
    Expression<String>? schedulerState,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lang != null) 'lang': lang,
      if (currentUnit != null) 'current_unit': currentUnit,
      if (schedulerState != null) 'scheduler_state': schedulerState,
    });
  }

  CourseProgressCompanion copyWith({
    Value<int>? id,
    Value<String>? lang,
    Value<String?>? currentUnit,
    Value<String?>? schedulerState,
  }) {
    return CourseProgressCompanion(
      id: id ?? this.id,
      lang: lang ?? this.lang,
      currentUnit: currentUnit ?? this.currentUnit,
      schedulerState: schedulerState ?? this.schedulerState,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (currentUnit.present) {
      map['current_unit'] = Variable<String>(currentUnit.value);
    }
    if (schedulerState.present) {
      map['scheduler_state'] = Variable<String>(schedulerState.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseProgressCompanion(')
          ..write('id: $id, ')
          ..write('lang: $lang, ')
          ..write('currentUnit: $currentUnit, ')
          ..write('schedulerState: $schedulerState')
          ..write(')'))
        .toString();
  }
}

class $DictionaryEntriesTable extends DictionaryEntries
    with TableInfo<$DictionaryEntriesTable, DictionaryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DictionaryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _wordMeta = const VerificationMeta('word');
  @override
  late final GeneratedColumn<String> word = GeneratedColumn<String>(
    'word',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [word, lang, translation];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dictionaryentry';
  @override
  VerificationContext validateIntegrity(
    Insertable<DictionaryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    } else if (isInserting) {
      context.missing(_wordMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_translationMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {word, lang, translation};
  @override
  DictionaryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DictionaryEntry(
      word: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      )!,
    );
  }

  @override
  $DictionaryEntriesTable createAlias(String alias) {
    return $DictionaryEntriesTable(attachedDatabase, alias);
  }
}

class DictionaryEntry extends DataClass implements Insertable<DictionaryEntry> {
  final String word;
  final String lang;
  final String translation;
  const DictionaryEntry({
    required this.word,
    required this.lang,
    required this.translation,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['word'] = Variable<String>(word);
    map['lang'] = Variable<String>(lang);
    map['translation'] = Variable<String>(translation);
    return map;
  }

  DictionaryEntriesCompanion toCompanion(bool nullToAbsent) {
    return DictionaryEntriesCompanion(
      word: Value(word),
      lang: Value(lang),
      translation: Value(translation),
    );
  }

  factory DictionaryEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DictionaryEntry(
      word: serializer.fromJson<String>(json['word']),
      lang: serializer.fromJson<String>(json['lang']),
      translation: serializer.fromJson<String>(json['translation']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'word': serializer.toJson<String>(word),
      'lang': serializer.toJson<String>(lang),
      'translation': serializer.toJson<String>(translation),
    };
  }

  DictionaryEntry copyWith({String? word, String? lang, String? translation}) =>
      DictionaryEntry(
        word: word ?? this.word,
        lang: lang ?? this.lang,
        translation: translation ?? this.translation,
      );
  DictionaryEntry copyWithCompanion(DictionaryEntriesCompanion data) {
    return DictionaryEntry(
      word: data.word.present ? data.word.value : this.word,
      lang: data.lang.present ? data.lang.value : this.lang,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DictionaryEntry(')
          ..write('word: $word, ')
          ..write('lang: $lang, ')
          ..write('translation: $translation')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(word, lang, translation);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DictionaryEntry &&
          other.word == this.word &&
          other.lang == this.lang &&
          other.translation == this.translation);
}

class DictionaryEntriesCompanion extends UpdateCompanion<DictionaryEntry> {
  final Value<String> word;
  final Value<String> lang;
  final Value<String> translation;
  final Value<int> rowid;
  const DictionaryEntriesCompanion({
    this.word = const Value.absent(),
    this.lang = const Value.absent(),
    this.translation = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DictionaryEntriesCompanion.insert({
    required String word,
    required String lang,
    required String translation,
    this.rowid = const Value.absent(),
  }) : word = Value(word),
       lang = Value(lang),
       translation = Value(translation);
  static Insertable<DictionaryEntry> custom({
    Expression<String>? word,
    Expression<String>? lang,
    Expression<String>? translation,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (word != null) 'word': word,
      if (lang != null) 'lang': lang,
      if (translation != null) 'translation': translation,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DictionaryEntriesCompanion copyWith({
    Value<String>? word,
    Value<String>? lang,
    Value<String>? translation,
    Value<int>? rowid,
  }) {
    return DictionaryEntriesCompanion(
      word: word ?? this.word,
      lang: lang ?? this.lang,
      translation: translation ?? this.translation,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (word.present) {
      map['word'] = Variable<String>(word.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DictionaryEntriesCompanion(')
          ..write('word: $word, ')
          ..write('lang: $lang, ')
          ..write('translation: $translation, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LikedSentencesTable extends LikedSentences
    with TableInfo<$LikedSentencesTable, LikedSentence> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LikedSentencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sentenceIdMeta = const VerificationMeta(
    'sentenceId',
  );
  @override
  late final GeneratedColumn<String> sentenceId = GeneratedColumn<String>(
    'sentence_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sentence (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [sentenceId, date];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'likedsentence';
  @override
  VerificationContext validateIntegrity(
    Insertable<LikedSentence> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sentence_id')) {
      context.handle(
        _sentenceIdMeta,
        sentenceId.isAcceptableOrUnknown(data['sentence_id']!, _sentenceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sentenceIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sentenceId};
  @override
  LikedSentence map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LikedSentence(
      sentenceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sentence_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
    );
  }

  @override
  $LikedSentencesTable createAlias(String alias) {
    return $LikedSentencesTable(attachedDatabase, alias);
  }
}

class LikedSentence extends DataClass implements Insertable<LikedSentence> {
  final String sentenceId;
  final DateTime date;
  const LikedSentence({required this.sentenceId, required this.date});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sentence_id'] = Variable<String>(sentenceId);
    map['date'] = Variable<DateTime>(date);
    return map;
  }

  LikedSentencesCompanion toCompanion(bool nullToAbsent) {
    return LikedSentencesCompanion(
      sentenceId: Value(sentenceId),
      date: Value(date),
    );
  }

  factory LikedSentence.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LikedSentence(
      sentenceId: serializer.fromJson<String>(json['sentenceId']),
      date: serializer.fromJson<DateTime>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sentenceId': serializer.toJson<String>(sentenceId),
      'date': serializer.toJson<DateTime>(date),
    };
  }

  LikedSentence copyWith({String? sentenceId, DateTime? date}) => LikedSentence(
    sentenceId: sentenceId ?? this.sentenceId,
    date: date ?? this.date,
  );
  LikedSentence copyWithCompanion(LikedSentencesCompanion data) {
    return LikedSentence(
      sentenceId: data.sentenceId.present
          ? data.sentenceId.value
          : this.sentenceId,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LikedSentence(')
          ..write('sentenceId: $sentenceId, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sentenceId, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LikedSentence &&
          other.sentenceId == this.sentenceId &&
          other.date == this.date);
}

class LikedSentencesCompanion extends UpdateCompanion<LikedSentence> {
  final Value<String> sentenceId;
  final Value<DateTime> date;
  final Value<int> rowid;
  const LikedSentencesCompanion({
    this.sentenceId = const Value.absent(),
    this.date = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LikedSentencesCompanion.insert({
    required String sentenceId,
    required DateTime date,
    this.rowid = const Value.absent(),
  }) : sentenceId = Value(sentenceId),
       date = Value(date);
  static Insertable<LikedSentence> custom({
    Expression<String>? sentenceId,
    Expression<DateTime>? date,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sentenceId != null) 'sentence_id': sentenceId,
      if (date != null) 'date': date,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LikedSentencesCompanion copyWith({
    Value<String>? sentenceId,
    Value<DateTime>? date,
    Value<int>? rowid,
  }) {
    return LikedSentencesCompanion(
      sentenceId: sentenceId ?? this.sentenceId,
      date: date ?? this.date,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sentenceId.present) {
      map['sentence_id'] = Variable<String>(sentenceId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LikedSentencesCompanion(')
          ..write('sentenceId: $sentenceId, ')
          ..write('date: $date, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LearnedSentencesTable extends LearnedSentences
    with TableInfo<$LearnedSentencesTable, LearnedSentence> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearnedSentencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sentenceKeyMeta = const VerificationMeta(
    'sentenceKey',
  );
  @override
  late final GeneratedColumn<String> sentenceKey = GeneratedColumn<String>(
    'sentence_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sentence (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [sentenceKey];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learnedsentence';
  @override
  VerificationContext validateIntegrity(
    Insertable<LearnedSentence> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sentence_key')) {
      context.handle(
        _sentenceKeyMeta,
        sentenceKey.isAcceptableOrUnknown(
          data['sentence_key']!,
          _sentenceKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sentenceKeyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sentenceKey};
  @override
  LearnedSentence map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearnedSentence(
      sentenceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sentence_key'],
      )!,
    );
  }

  @override
  $LearnedSentencesTable createAlias(String alias) {
    return $LearnedSentencesTable(attachedDatabase, alias);
  }
}

class LearnedSentence extends DataClass implements Insertable<LearnedSentence> {
  final String sentenceKey;
  const LearnedSentence({required this.sentenceKey});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sentence_key'] = Variable<String>(sentenceKey);
    return map;
  }

  LearnedSentencesCompanion toCompanion(bool nullToAbsent) {
    return LearnedSentencesCompanion(sentenceKey: Value(sentenceKey));
  }

  factory LearnedSentence.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearnedSentence(
      sentenceKey: serializer.fromJson<String>(json['sentenceKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sentenceKey': serializer.toJson<String>(sentenceKey),
    };
  }

  LearnedSentence copyWith({String? sentenceKey}) =>
      LearnedSentence(sentenceKey: sentenceKey ?? this.sentenceKey);
  LearnedSentence copyWithCompanion(LearnedSentencesCompanion data) {
    return LearnedSentence(
      sentenceKey: data.sentenceKey.present
          ? data.sentenceKey.value
          : this.sentenceKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearnedSentence(')
          ..write('sentenceKey: $sentenceKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => sentenceKey.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearnedSentence && other.sentenceKey == this.sentenceKey);
}

class LearnedSentencesCompanion extends UpdateCompanion<LearnedSentence> {
  final Value<String> sentenceKey;
  final Value<int> rowid;
  const LearnedSentencesCompanion({
    this.sentenceKey = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LearnedSentencesCompanion.insert({
    required String sentenceKey,
    this.rowid = const Value.absent(),
  }) : sentenceKey = Value(sentenceKey);
  static Insertable<LearnedSentence> custom({
    Expression<String>? sentenceKey,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sentenceKey != null) 'sentence_key': sentenceKey,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LearnedSentencesCompanion copyWith({
    Value<String>? sentenceKey,
    Value<int>? rowid,
  }) {
    return LearnedSentencesCompanion(
      sentenceKey: sentenceKey ?? this.sentenceKey,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sentenceKey.present) {
      map['sentence_key'] = Variable<String>(sentenceKey.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearnedSentencesCompanion(')
          ..write('sentenceKey: $sentenceKey, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TagCardsTable extends TagCards with TableInfo<$TagCardsTable, TagCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueMeta = const VerificationMeta('due');
  @override
  late final GeneratedColumn<DateTime> due = GeneratedColumn<DateTime>(
    'due',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardJsonMeta = const VerificationMeta(
    'cardJson',
  );
  @override
  late final GeneratedColumn<String> cardJson = GeneratedColumn<String>(
    'card_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isNewMeta = const VerificationMeta('isNew');
  @override
  late final GeneratedColumn<bool> isNew = GeneratedColumn<bool>(
    'new',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("new" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [tag, due, cardJson, isNew];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tagcard';
  @override
  VerificationContext validateIntegrity(
    Insertable<TagCard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    if (data.containsKey('due')) {
      context.handle(
        _dueMeta,
        due.isAcceptableOrUnknown(data['due']!, _dueMeta),
      );
    } else if (isInserting) {
      context.missing(_dueMeta);
    }
    if (data.containsKey('card_json')) {
      context.handle(
        _cardJsonMeta,
        cardJson.isAcceptableOrUnknown(data['card_json']!, _cardJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_cardJsonMeta);
    }
    if (data.containsKey('new')) {
      context.handle(
        _isNewMeta,
        isNew.isAcceptableOrUnknown(data['new']!, _isNewMeta),
      );
    } else if (isInserting) {
      context.missing(_isNewMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tag};
  @override
  TagCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TagCard(
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      )!,
      due: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due'],
      )!,
      cardJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_json'],
      )!,
      isNew: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}new'],
      )!,
    );
  }

  @override
  $TagCardsTable createAlias(String alias) {
    return $TagCardsTable(attachedDatabase, alias);
  }
}

class TagCard extends DataClass implements Insertable<TagCard> {
  final String tag;
  final DateTime due;
  final String cardJson;
  final bool isNew;
  const TagCard({
    required this.tag,
    required this.due,
    required this.cardJson,
    required this.isNew,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['tag'] = Variable<String>(tag);
    map['due'] = Variable<DateTime>(due);
    map['card_json'] = Variable<String>(cardJson);
    map['new'] = Variable<bool>(isNew);
    return map;
  }

  TagCardsCompanion toCompanion(bool nullToAbsent) {
    return TagCardsCompanion(
      tag: Value(tag),
      due: Value(due),
      cardJson: Value(cardJson),
      isNew: Value(isNew),
    );
  }

  factory TagCard.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TagCard(
      tag: serializer.fromJson<String>(json['tag']),
      due: serializer.fromJson<DateTime>(json['due']),
      cardJson: serializer.fromJson<String>(json['cardJson']),
      isNew: serializer.fromJson<bool>(json['isNew']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tag': serializer.toJson<String>(tag),
      'due': serializer.toJson<DateTime>(due),
      'cardJson': serializer.toJson<String>(cardJson),
      'isNew': serializer.toJson<bool>(isNew),
    };
  }

  TagCard copyWith({
    String? tag,
    DateTime? due,
    String? cardJson,
    bool? isNew,
  }) => TagCard(
    tag: tag ?? this.tag,
    due: due ?? this.due,
    cardJson: cardJson ?? this.cardJson,
    isNew: isNew ?? this.isNew,
  );
  TagCard copyWithCompanion(TagCardsCompanion data) {
    return TagCard(
      tag: data.tag.present ? data.tag.value : this.tag,
      due: data.due.present ? data.due.value : this.due,
      cardJson: data.cardJson.present ? data.cardJson.value : this.cardJson,
      isNew: data.isNew.present ? data.isNew.value : this.isNew,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TagCard(')
          ..write('tag: $tag, ')
          ..write('due: $due, ')
          ..write('cardJson: $cardJson, ')
          ..write('isNew: $isNew')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(tag, due, cardJson, isNew);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TagCard &&
          other.tag == this.tag &&
          other.due == this.due &&
          other.cardJson == this.cardJson &&
          other.isNew == this.isNew);
}

class TagCardsCompanion extends UpdateCompanion<TagCard> {
  final Value<String> tag;
  final Value<DateTime> due;
  final Value<String> cardJson;
  final Value<bool> isNew;
  final Value<int> rowid;
  const TagCardsCompanion({
    this.tag = const Value.absent(),
    this.due = const Value.absent(),
    this.cardJson = const Value.absent(),
    this.isNew = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TagCardsCompanion.insert({
    required String tag,
    required DateTime due,
    required String cardJson,
    required bool isNew,
    this.rowid = const Value.absent(),
  }) : tag = Value(tag),
       due = Value(due),
       cardJson = Value(cardJson),
       isNew = Value(isNew);
  static Insertable<TagCard> custom({
    Expression<String>? tag,
    Expression<DateTime>? due,
    Expression<String>? cardJson,
    Expression<bool>? isNew,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tag != null) 'tag': tag,
      if (due != null) 'due': due,
      if (cardJson != null) 'card_json': cardJson,
      if (isNew != null) 'new': isNew,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TagCardsCompanion copyWith({
    Value<String>? tag,
    Value<DateTime>? due,
    Value<String>? cardJson,
    Value<bool>? isNew,
    Value<int>? rowid,
  }) {
    return TagCardsCompanion(
      tag: tag ?? this.tag,
      due: due ?? this.due,
      cardJson: cardJson ?? this.cardJson,
      isNew: isNew ?? this.isNew,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (due.present) {
      map['due'] = Variable<DateTime>(due.value);
    }
    if (cardJson.present) {
      map['card_json'] = Variable<String>(cardJson.value);
    }
    if (isNew.present) {
      map['new'] = Variable<bool>(isNew.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagCardsCompanion(')
          ..write('tag: $tag, ')
          ..write('due: $due, ')
          ..write('cardJson: $cardJson, ')
          ..write('isNew: $isNew, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LicensesTable extends Licenses with TableInfo<$LicensesTable, License> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LicensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _licenseTextMeta = const VerificationMeta(
    'licenseText',
  );
  @override
  late final GeneratedColumn<String> licenseText = GeneratedColumn<String>(
    'text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _useMeta = const VerificationMeta('use');
  @override
  late final GeneratedColumn<String> use = GeneratedColumn<String>(
    'use',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant("Lernilo Content"),
  );
  @override
  List<GeneratedColumn> get $columns => [id, licenseText, use];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'licence';
  @override
  VerificationContext validateIntegrity(
    Insertable<License> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('text')) {
      context.handle(
        _licenseTextMeta,
        licenseText.isAcceptableOrUnknown(data['text']!, _licenseTextMeta),
      );
    } else if (isInserting) {
      context.missing(_licenseTextMeta);
    }
    if (data.containsKey('use')) {
      context.handle(
        _useMeta,
        use.isAcceptableOrUnknown(data['use']!, _useMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  License map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return License(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      licenseText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      )!,
      use: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}use'],
      )!,
    );
  }

  @override
  $LicensesTable createAlias(String alias) {
    return $LicensesTable(attachedDatabase, alias);
  }
}

class License extends DataClass implements Insertable<License> {
  final int id;
  final String licenseText;
  final String use;
  const License({
    required this.id,
    required this.licenseText,
    required this.use,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['text'] = Variable<String>(licenseText);
    map['use'] = Variable<String>(use);
    return map;
  }

  LicensesCompanion toCompanion(bool nullToAbsent) {
    return LicensesCompanion(
      id: Value(id),
      licenseText: Value(licenseText),
      use: Value(use),
    );
  }

  factory License.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return License(
      id: serializer.fromJson<int>(json['id']),
      licenseText: serializer.fromJson<String>(json['licenseText']),
      use: serializer.fromJson<String>(json['use']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'licenseText': serializer.toJson<String>(licenseText),
      'use': serializer.toJson<String>(use),
    };
  }

  License copyWith({int? id, String? licenseText, String? use}) => License(
    id: id ?? this.id,
    licenseText: licenseText ?? this.licenseText,
    use: use ?? this.use,
  );
  License copyWithCompanion(LicensesCompanion data) {
    return License(
      id: data.id.present ? data.id.value : this.id,
      licenseText: data.licenseText.present
          ? data.licenseText.value
          : this.licenseText,
      use: data.use.present ? data.use.value : this.use,
    );
  }

  @override
  String toString() {
    return (StringBuffer('License(')
          ..write('id: $id, ')
          ..write('licenseText: $licenseText, ')
          ..write('use: $use')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, licenseText, use);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is License &&
          other.id == this.id &&
          other.licenseText == this.licenseText &&
          other.use == this.use);
}

class LicensesCompanion extends UpdateCompanion<License> {
  final Value<int> id;
  final Value<String> licenseText;
  final Value<String> use;
  const LicensesCompanion({
    this.id = const Value.absent(),
    this.licenseText = const Value.absent(),
    this.use = const Value.absent(),
  });
  LicensesCompanion.insert({
    this.id = const Value.absent(),
    required String licenseText,
    this.use = const Value.absent(),
  }) : licenseText = Value(licenseText);
  static Insertable<License> custom({
    Expression<int>? id,
    Expression<String>? licenseText,
    Expression<String>? use,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (licenseText != null) 'text': licenseText,
      if (use != null) 'use': use,
    });
  }

  LicensesCompanion copyWith({
    Value<int>? id,
    Value<String>? licenseText,
    Value<String>? use,
  }) {
    return LicensesCompanion(
      id: id ?? this.id,
      licenseText: licenseText ?? this.licenseText,
      use: use ?? this.use,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (licenseText.present) {
      map['text'] = Variable<String>(licenseText.value);
    }
    if (use.present) {
      map['use'] = Variable<String>(use.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LicensesCompanion(')
          ..write('id: $id, ')
          ..write('licenseText: $licenseText, ')
          ..write('use: $use')
          ..write(')'))
        .toString();
  }
}

abstract class _$Database extends GeneratedDatabase {
  _$Database(QueryExecutor e) : super(e);
  $DatabaseManager get managers => $DatabaseManager(this);
  late final $SentencesTable sentences = $SentencesTable(this);
  late final $SentenceTagsTable sentenceTags = $SentenceTagsTable(this);
  late final $SentenceTranslationLinksTable sentenceTranslationLinks =
      $SentenceTranslationLinksTable(this);
  late final $SupportedLanguagesTable supportedLanguages =
      $SupportedLanguagesTable(this);
  late final $UnitsTable units = $UnitsTable(this);
  late final $CourseProgressTable courseProgress = $CourseProgressTable(this);
  late final $DictionaryEntriesTable dictionaryEntries =
      $DictionaryEntriesTable(this);
  late final $LikedSentencesTable likedSentences = $LikedSentencesTable(this);
  late final $LearnedSentencesTable learnedSentences = $LearnedSentencesTable(
    this,
  );
  late final $TagCardsTable tagCards = $TagCardsTable(this);
  late final $LicensesTable licenses = $LicensesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sentences,
    sentenceTags,
    sentenceTranslationLinks,
    supportedLanguages,
    units,
    courseProgress,
    dictionaryEntries,
    likedSentences,
    learnedSentences,
    tagCards,
    licenses,
  ];
}

typedef $$SentencesTableCreateCompanionBuilder =
    SentencesCompanion Function({
      required String id,
      required String content,
      required String author,
      Value<String> lang,
      Value<int> rowid,
    });
typedef $$SentencesTableUpdateCompanionBuilder =
    SentencesCompanion Function({
      Value<String> id,
      Value<String> content,
      Value<String> author,
      Value<String> lang,
      Value<int> rowid,
    });

final class $$SentencesTableReferences
    extends BaseReferences<_$Database, $SentencesTable, Sentence> {
  $$SentencesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SentenceTagsTable, List<SentenceTag>>
  _sentenceTagsRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.sentenceTags,
    aliasName: 'sentence__id__sentencetag__sentence_key',
  );

  $$SentenceTagsTableProcessedTableManager get sentenceTagsRefs {
    final manager = $$SentenceTagsTableTableManager(
      $_db,
      $_db.sentenceTags,
    ).filter((f) => f.sentenceKey.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sentenceTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LikedSentencesTable, List<LikedSentence>>
  _likedSentencesRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.likedSentences,
    aliasName: 'sentence__id__likedsentence__sentence_id',
  );

  $$LikedSentencesTableProcessedTableManager get likedSentencesRefs {
    final manager = $$LikedSentencesTableTableManager(
      $_db,
      $_db.likedSentences,
    ).filter((f) => f.sentenceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_likedSentencesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LearnedSentencesTable, List<LearnedSentence>>
  _learnedSentencesRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.learnedSentences,
    aliasName: 'sentence__id__learnedsentence__sentence_key',
  );

  $$LearnedSentencesTableProcessedTableManager get learnedSentencesRefs {
    final manager = $$LearnedSentencesTableTableManager(
      $_db,
      $_db.learnedSentences,
    ).filter((f) => f.sentenceKey.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _learnedSentencesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SentencesTableFilterComposer
    extends Composer<_$Database, $SentencesTable> {
  $$SentencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sentenceTagsRefs(
    Expression<bool> Function($$SentenceTagsTableFilterComposer f) f,
  ) {
    final $$SentenceTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sentenceTags,
      getReferencedColumn: (t) => t.sentenceKey,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentenceTagsTableFilterComposer(
            $db: $db,
            $table: $db.sentenceTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> likedSentencesRefs(
    Expression<bool> Function($$LikedSentencesTableFilterComposer f) f,
  ) {
    final $$LikedSentencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.likedSentences,
      getReferencedColumn: (t) => t.sentenceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LikedSentencesTableFilterComposer(
            $db: $db,
            $table: $db.likedSentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> learnedSentencesRefs(
    Expression<bool> Function($$LearnedSentencesTableFilterComposer f) f,
  ) {
    final $$LearnedSentencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.learnedSentences,
      getReferencedColumn: (t) => t.sentenceKey,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearnedSentencesTableFilterComposer(
            $db: $db,
            $table: $db.learnedSentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SentencesTableOrderingComposer
    extends Composer<_$Database, $SentencesTable> {
  $$SentencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SentencesTableAnnotationComposer
    extends Composer<_$Database, $SentencesTable> {
  $$SentencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  Expression<T> sentenceTagsRefs<T extends Object>(
    Expression<T> Function($$SentenceTagsTableAnnotationComposer a) f,
  ) {
    final $$SentenceTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sentenceTags,
      getReferencedColumn: (t) => t.sentenceKey,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentenceTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.sentenceTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> likedSentencesRefs<T extends Object>(
    Expression<T> Function($$LikedSentencesTableAnnotationComposer a) f,
  ) {
    final $$LikedSentencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.likedSentences,
      getReferencedColumn: (t) => t.sentenceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LikedSentencesTableAnnotationComposer(
            $db: $db,
            $table: $db.likedSentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> learnedSentencesRefs<T extends Object>(
    Expression<T> Function($$LearnedSentencesTableAnnotationComposer a) f,
  ) {
    final $$LearnedSentencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.learnedSentences,
      getReferencedColumn: (t) => t.sentenceKey,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearnedSentencesTableAnnotationComposer(
            $db: $db,
            $table: $db.learnedSentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SentencesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $SentencesTable,
          Sentence,
          $$SentencesTableFilterComposer,
          $$SentencesTableOrderingComposer,
          $$SentencesTableAnnotationComposer,
          $$SentencesTableCreateCompanionBuilder,
          $$SentencesTableUpdateCompanionBuilder,
          (Sentence, $$SentencesTableReferences),
          Sentence,
          PrefetchHooks Function({
            bool sentenceTagsRefs,
            bool likedSentencesRefs,
            bool learnedSentencesRefs,
          })
        > {
  $$SentencesTableTableManager(_$Database db, $SentencesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SentencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SentencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SentencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String> author = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SentencesCompanion(
                id: id,
                content: content,
                author: author,
                lang: lang,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String content,
                required String author,
                Value<String> lang = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SentencesCompanion.insert(
                id: id,
                content: content,
                author: author,
                lang: lang,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SentencesTable, Sentence>(table),
                  $$SentencesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sentenceTagsRefs = false,
                likedSentencesRefs = false,
                learnedSentencesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sentenceTagsRefs) db.sentenceTags,
                    if (likedSentencesRefs) db.likedSentences,
                    if (learnedSentencesRefs) db.learnedSentences,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sentenceTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          Sentence,
                          $SentencesTable,
                          SentenceTag,
                          $SentenceTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SentencesTableReferences
                              ._sentenceTagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SentencesTableReferences(
                                db,
                                table,
                                p0,
                              ).sentenceTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sentence_key',
                          typedResults: items,
                        ),
                      if (likedSentencesRefs)
                        await $_getPrefetchedDataByColumns<
                          Sentence,
                          $SentencesTable,
                          LikedSentence,
                          $LikedSentencesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SentencesTableReferences
                              ._likedSentencesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SentencesTableReferences(
                                db,
                                table,
                                p0,
                              ).likedSentencesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sentence_id',
                          typedResults: items,
                        ),
                      if (learnedSentencesRefs)
                        await $_getPrefetchedDataByColumns<
                          Sentence,
                          $SentencesTable,
                          LearnedSentence,
                          $LearnedSentencesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SentencesTableReferences
                              ._learnedSentencesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SentencesTableReferences(
                                db,
                                table,
                                p0,
                              ).learnedSentencesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sentence_key',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SentencesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $SentencesTable,
      Sentence,
      $$SentencesTableFilterComposer,
      $$SentencesTableOrderingComposer,
      $$SentencesTableAnnotationComposer,
      $$SentencesTableCreateCompanionBuilder,
      $$SentencesTableUpdateCompanionBuilder,
      (Sentence, $$SentencesTableReferences),
      Sentence,
      PrefetchHooks Function({
        bool sentenceTagsRefs,
        bool likedSentencesRefs,
        bool learnedSentencesRefs,
      })
    >;
typedef $$SentenceTagsTableCreateCompanionBuilder =
    SentenceTagsCompanion Function({
      required String sentenceKey,
      required String tag,
      Value<int> rowid,
    });
typedef $$SentenceTagsTableUpdateCompanionBuilder =
    SentenceTagsCompanion Function({
      Value<String> sentenceKey,
      Value<String> tag,
      Value<int> rowid,
    });

final class $$SentenceTagsTableReferences
    extends BaseReferences<_$Database, $SentenceTagsTable, SentenceTag> {
  $$SentenceTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SentencesTable _sentenceKeyTable(_$Database db) =>
      db.sentences.createAlias('sentencetag__sentence_key__sentence__id');

  $$SentencesTableProcessedTableManager get sentenceKey {
    final $_column = $_itemColumn<String>('sentence_key')!;

    final manager = $$SentencesTableTableManager(
      $_db,
      $_db.sentences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sentenceKeyTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SentenceTagsTableFilterComposer
    extends Composer<_$Database, $SentenceTagsTable> {
  $$SentenceTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  $$SentencesTableFilterComposer get sentenceKey {
    final $$SentencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceKey,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableFilterComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SentenceTagsTableOrderingComposer
    extends Composer<_$Database, $SentenceTagsTable> {
  $$SentenceTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  $$SentencesTableOrderingComposer get sentenceKey {
    final $$SentencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceKey,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableOrderingComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SentenceTagsTableAnnotationComposer
    extends Composer<_$Database, $SentenceTagsTable> {
  $$SentenceTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  $$SentencesTableAnnotationComposer get sentenceKey {
    final $$SentencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceKey,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableAnnotationComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SentenceTagsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $SentenceTagsTable,
          SentenceTag,
          $$SentenceTagsTableFilterComposer,
          $$SentenceTagsTableOrderingComposer,
          $$SentenceTagsTableAnnotationComposer,
          $$SentenceTagsTableCreateCompanionBuilder,
          $$SentenceTagsTableUpdateCompanionBuilder,
          (SentenceTag, $$SentenceTagsTableReferences),
          SentenceTag,
          PrefetchHooks Function({bool sentenceKey})
        > {
  $$SentenceTagsTableTableManager(_$Database db, $SentenceTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SentenceTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SentenceTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SentenceTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sentenceKey = const Value.absent(),
                Value<String> tag = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SentenceTagsCompanion(
                sentenceKey: sentenceKey,
                tag: tag,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sentenceKey,
                required String tag,
                Value<int> rowid = const Value.absent(),
              }) => SentenceTagsCompanion.insert(
                sentenceKey: sentenceKey,
                tag: tag,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SentenceTagsTable, SentenceTag>(table),
                  $$SentenceTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sentenceKey = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sentenceKey) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sentenceKey,
                                referencedTable: $$SentenceTagsTableReferences
                                    ._sentenceKeyTable(db),
                                referencedColumn: $$SentenceTagsTableReferences
                                    ._sentenceKeyTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SentenceTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $SentenceTagsTable,
      SentenceTag,
      $$SentenceTagsTableFilterComposer,
      $$SentenceTagsTableOrderingComposer,
      $$SentenceTagsTableAnnotationComposer,
      $$SentenceTagsTableCreateCompanionBuilder,
      $$SentenceTagsTableUpdateCompanionBuilder,
      (SentenceTag, $$SentenceTagsTableReferences),
      SentenceTag,
      PrefetchHooks Function({bool sentenceKey})
    >;
typedef $$SentenceTranslationLinksTableCreateCompanionBuilder =
    SentenceTranslationLinksCompanion Function({
      required String sentenceId,
      required String translationId,
      Value<int> rowid,
    });
typedef $$SentenceTranslationLinksTableUpdateCompanionBuilder =
    SentenceTranslationLinksCompanion Function({
      Value<String> sentenceId,
      Value<String> translationId,
      Value<int> rowid,
    });

final class $$SentenceTranslationLinksTableReferences
    extends
        BaseReferences<
          _$Database,
          $SentenceTranslationLinksTable,
          SentenceTranslationLink
        > {
  $$SentenceTranslationLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SentencesTable _sentenceIdTable(_$Database db) => db.sentences
      .createAlias('sentencetranslationlink__sentence_id__sentence__id');

  $$SentencesTableProcessedTableManager get sentenceId {
    final $_column = $_itemColumn<String>('sentence_id')!;

    final manager = $$SentencesTableTableManager(
      $_db,
      $_db.sentences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sentenceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SentencesTable _translationIdTable(_$Database db) => db.sentences
      .createAlias('sentencetranslationlink__translation_id__sentence__id');

  $$SentencesTableProcessedTableManager get translationId {
    final $_column = $_itemColumn<String>('translation_id')!;

    final manager = $$SentencesTableTableManager(
      $_db,
      $_db.sentences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_translationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SentenceTranslationLinksTableFilterComposer
    extends Composer<_$Database, $SentenceTranslationLinksTable> {
  $$SentenceTranslationLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SentencesTableFilterComposer get sentenceId {
    final $$SentencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceId,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableFilterComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SentencesTableFilterComposer get translationId {
    final $$SentencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.translationId,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableFilterComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SentenceTranslationLinksTableOrderingComposer
    extends Composer<_$Database, $SentenceTranslationLinksTable> {
  $$SentenceTranslationLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SentencesTableOrderingComposer get sentenceId {
    final $$SentencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceId,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableOrderingComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SentencesTableOrderingComposer get translationId {
    final $$SentencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.translationId,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableOrderingComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SentenceTranslationLinksTableAnnotationComposer
    extends Composer<_$Database, $SentenceTranslationLinksTable> {
  $$SentenceTranslationLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SentencesTableAnnotationComposer get sentenceId {
    final $$SentencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceId,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableAnnotationComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SentencesTableAnnotationComposer get translationId {
    final $$SentencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.translationId,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableAnnotationComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SentenceTranslationLinksTableTableManager
    extends
        RootTableManager<
          _$Database,
          $SentenceTranslationLinksTable,
          SentenceTranslationLink,
          $$SentenceTranslationLinksTableFilterComposer,
          $$SentenceTranslationLinksTableOrderingComposer,
          $$SentenceTranslationLinksTableAnnotationComposer,
          $$SentenceTranslationLinksTableCreateCompanionBuilder,
          $$SentenceTranslationLinksTableUpdateCompanionBuilder,
          (SentenceTranslationLink, $$SentenceTranslationLinksTableReferences),
          SentenceTranslationLink,
          PrefetchHooks Function({bool sentenceId, bool translationId})
        > {
  $$SentenceTranslationLinksTableTableManager(
    _$Database db,
    $SentenceTranslationLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SentenceTranslationLinksTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SentenceTranslationLinksTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SentenceTranslationLinksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> sentenceId = const Value.absent(),
                Value<String> translationId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SentenceTranslationLinksCompanion(
                sentenceId: sentenceId,
                translationId: translationId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sentenceId,
                required String translationId,
                Value<int> rowid = const Value.absent(),
              }) => SentenceTranslationLinksCompanion.insert(
                sentenceId: sentenceId,
                translationId: translationId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $SentenceTranslationLinksTable,
                    SentenceTranslationLink
                  >(table),
                  $$SentenceTranslationLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sentenceId = false, translationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sentenceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sentenceId,
                                referencedTable:
                                    $$SentenceTranslationLinksTableReferences
                                        ._sentenceIdTable(db),
                                referencedColumn:
                                    $$SentenceTranslationLinksTableReferences
                                        ._sentenceIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (translationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.translationId,
                                referencedTable:
                                    $$SentenceTranslationLinksTableReferences
                                        ._translationIdTable(db),
                                referencedColumn:
                                    $$SentenceTranslationLinksTableReferences
                                        ._translationIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SentenceTranslationLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $SentenceTranslationLinksTable,
      SentenceTranslationLink,
      $$SentenceTranslationLinksTableFilterComposer,
      $$SentenceTranslationLinksTableOrderingComposer,
      $$SentenceTranslationLinksTableAnnotationComposer,
      $$SentenceTranslationLinksTableCreateCompanionBuilder,
      $$SentenceTranslationLinksTableUpdateCompanionBuilder,
      (SentenceTranslationLink, $$SentenceTranslationLinksTableReferences),
      SentenceTranslationLink,
      PrefetchHooks Function({bool sentenceId, bool translationId})
    >;
typedef $$SupportedLanguagesTableCreateCompanionBuilder =
    SupportedLanguagesCompanion Function({
      required String id,
      required String name,
      required String version,
      Value<int> rowid,
    });
typedef $$SupportedLanguagesTableUpdateCompanionBuilder =
    SupportedLanguagesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> version,
      Value<int> rowid,
    });

final class $$SupportedLanguagesTableReferences
    extends
        BaseReferences<
          _$Database,
          $SupportedLanguagesTable,
          SupportedLanguage
        > {
  $$SupportedLanguagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$UnitsTable, List<Unit>> _unitsRefsTable(
    _$Database db,
  ) => MultiTypedResultKey.fromTable(
    db.units,
    aliasName: 'supportedlanguage__id__unit__lang',
  );

  $$UnitsTableProcessedTableManager get unitsRefs {
    final manager = $$UnitsTableTableManager(
      $_db,
      $_db.units,
    ).filter((f) => f.lang.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_unitsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CourseProgressTable, List<CourseProgressData>>
  _courseProgressRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.courseProgress,
    aliasName: 'supportedlanguage__id__courseprogress__lang',
  );

  $$CourseProgressTableProcessedTableManager get courseProgressRefs {
    final manager = $$CourseProgressTableTableManager(
      $_db,
      $_db.courseProgress,
    ).filter((f) => f.lang.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseProgressRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SupportedLanguagesTableFilterComposer
    extends Composer<_$Database, $SupportedLanguagesTable> {
  $$SupportedLanguagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> unitsRefs(
    Expression<bool> Function($$UnitsTableFilterComposer f) f,
  ) {
    final $$UnitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.lang,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableFilterComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> courseProgressRefs(
    Expression<bool> Function($$CourseProgressTableFilterComposer f) f,
  ) {
    final $$CourseProgressTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseProgress,
      getReferencedColumn: (t) => t.lang,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseProgressTableFilterComposer(
            $db: $db,
            $table: $db.courseProgress,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SupportedLanguagesTableOrderingComposer
    extends Composer<_$Database, $SupportedLanguagesTable> {
  $$SupportedLanguagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SupportedLanguagesTableAnnotationComposer
    extends Composer<_$Database, $SupportedLanguagesTable> {
  $$SupportedLanguagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  Expression<T> unitsRefs<T extends Object>(
    Expression<T> Function($$UnitsTableAnnotationComposer a) f,
  ) {
    final $$UnitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.lang,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableAnnotationComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> courseProgressRefs<T extends Object>(
    Expression<T> Function($$CourseProgressTableAnnotationComposer a) f,
  ) {
    final $$CourseProgressTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseProgress,
      getReferencedColumn: (t) => t.lang,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseProgressTableAnnotationComposer(
            $db: $db,
            $table: $db.courseProgress,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SupportedLanguagesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $SupportedLanguagesTable,
          SupportedLanguage,
          $$SupportedLanguagesTableFilterComposer,
          $$SupportedLanguagesTableOrderingComposer,
          $$SupportedLanguagesTableAnnotationComposer,
          $$SupportedLanguagesTableCreateCompanionBuilder,
          $$SupportedLanguagesTableUpdateCompanionBuilder,
          (SupportedLanguage, $$SupportedLanguagesTableReferences),
          SupportedLanguage,
          PrefetchHooks Function({bool unitsRefs, bool courseProgressRefs})
        > {
  $$SupportedLanguagesTableTableManager(
    _$Database db,
    $SupportedLanguagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SupportedLanguagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SupportedLanguagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SupportedLanguagesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SupportedLanguagesCompanion(
                id: id,
                name: name,
                version: version,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String version,
                Value<int> rowid = const Value.absent(),
              }) => SupportedLanguagesCompanion.insert(
                id: id,
                name: name,
                version: version,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SupportedLanguagesTable, SupportedLanguage>(
                    table,
                  ),
                  $$SupportedLanguagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({unitsRefs = false, courseProgressRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (unitsRefs) db.units,
                    if (courseProgressRefs) db.courseProgress,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (unitsRefs)
                        await $_getPrefetchedDataByColumns<
                          SupportedLanguage,
                          $SupportedLanguagesTable,
                          Unit,
                          $UnitsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SupportedLanguagesTableReferences
                              ._unitsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SupportedLanguagesTableReferences(
                                db,
                                table,
                                p0,
                              ).unitsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lang',
                          typedResults: items,
                        ),
                      if (courseProgressRefs)
                        await $_getPrefetchedDataByColumns<
                          SupportedLanguage,
                          $SupportedLanguagesTable,
                          CourseProgressData,
                          $CourseProgressTable
                        >(
                          currentTable: table,
                          referencedTable: $$SupportedLanguagesTableReferences
                              ._courseProgressRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SupportedLanguagesTableReferences(
                                db,
                                table,
                                p0,
                              ).courseProgressRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lang',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SupportedLanguagesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $SupportedLanguagesTable,
      SupportedLanguage,
      $$SupportedLanguagesTableFilterComposer,
      $$SupportedLanguagesTableOrderingComposer,
      $$SupportedLanguagesTableAnnotationComposer,
      $$SupportedLanguagesTableCreateCompanionBuilder,
      $$SupportedLanguagesTableUpdateCompanionBuilder,
      (SupportedLanguage, $$SupportedLanguagesTableReferences),
      SupportedLanguage,
      PrefetchHooks Function({bool unitsRefs, bool courseProgressRefs})
    >;
typedef $$UnitsTableCreateCompanionBuilder =
    UnitsCompanion Function({
      required int orderId,
      required String name,
      required String id,
      required String lang,
      required String newTags,
      required String newSentences,
      required String exampleSentences,
      Value<int> rowid,
    });
typedef $$UnitsTableUpdateCompanionBuilder =
    UnitsCompanion Function({
      Value<int> orderId,
      Value<String> name,
      Value<String> id,
      Value<String> lang,
      Value<String> newTags,
      Value<String> newSentences,
      Value<String> exampleSentences,
      Value<int> rowid,
    });

final class $$UnitsTableReferences
    extends BaseReferences<_$Database, $UnitsTable, Unit> {
  $$UnitsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SupportedLanguagesTable _langTable(_$Database db) =>
      db.supportedLanguages.createAlias('unit__lang__supportedlanguage__id');

  $$SupportedLanguagesTableProcessedTableManager get lang {
    final $_column = $_itemColumn<String>('lang')!;

    final manager = $$SupportedLanguagesTableTableManager(
      $_db,
      $_db.supportedLanguages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_langTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CourseProgressTable, List<CourseProgressData>>
  _courseProgressRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.courseProgress,
    aliasName: 'unit__id__courseprogress__current_unit',
  );

  $$CourseProgressTableProcessedTableManager get courseProgressRefs {
    final manager = $$CourseProgressTableTableManager(
      $_db,
      $_db.courseProgress,
    ).filter((f) => f.currentUnit.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseProgressRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UnitsTableFilterComposer extends Composer<_$Database, $UnitsTable> {
  $$UnitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newTags => $composableBuilder(
    column: $table.newTags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newSentences => $composableBuilder(
    column: $table.newSentences,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exampleSentences => $composableBuilder(
    column: $table.exampleSentences,
    builder: (column) => ColumnFilters(column),
  );

  $$SupportedLanguagesTableFilterComposer get lang {
    final $$SupportedLanguagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lang,
      referencedTable: $db.supportedLanguages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupportedLanguagesTableFilterComposer(
            $db: $db,
            $table: $db.supportedLanguages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> courseProgressRefs(
    Expression<bool> Function($$CourseProgressTableFilterComposer f) f,
  ) {
    final $$CourseProgressTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseProgress,
      getReferencedColumn: (t) => t.currentUnit,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseProgressTableFilterComposer(
            $db: $db,
            $table: $db.courseProgress,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UnitsTableOrderingComposer extends Composer<_$Database, $UnitsTable> {
  $$UnitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newTags => $composableBuilder(
    column: $table.newTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newSentences => $composableBuilder(
    column: $table.newSentences,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exampleSentences => $composableBuilder(
    column: $table.exampleSentences,
    builder: (column) => ColumnOrderings(column),
  );

  $$SupportedLanguagesTableOrderingComposer get lang {
    final $$SupportedLanguagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lang,
      referencedTable: $db.supportedLanguages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupportedLanguagesTableOrderingComposer(
            $db: $db,
            $table: $db.supportedLanguages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UnitsTableAnnotationComposer extends Composer<_$Database, $UnitsTable> {
  $$UnitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get orderId =>
      $composableBuilder(column: $table.orderId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get newTags =>
      $composableBuilder(column: $table.newTags, builder: (column) => column);

  GeneratedColumn<String> get newSentences => $composableBuilder(
    column: $table.newSentences,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exampleSentences => $composableBuilder(
    column: $table.exampleSentences,
    builder: (column) => column,
  );

  $$SupportedLanguagesTableAnnotationComposer get lang {
    final $$SupportedLanguagesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.lang,
          referencedTable: $db.supportedLanguages,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SupportedLanguagesTableAnnotationComposer(
                $db: $db,
                $table: $db.supportedLanguages,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> courseProgressRefs<T extends Object>(
    Expression<T> Function($$CourseProgressTableAnnotationComposer a) f,
  ) {
    final $$CourseProgressTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseProgress,
      getReferencedColumn: (t) => t.currentUnit,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseProgressTableAnnotationComposer(
            $db: $db,
            $table: $db.courseProgress,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UnitsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $UnitsTable,
          Unit,
          $$UnitsTableFilterComposer,
          $$UnitsTableOrderingComposer,
          $$UnitsTableAnnotationComposer,
          $$UnitsTableCreateCompanionBuilder,
          $$UnitsTableUpdateCompanionBuilder,
          (Unit, $$UnitsTableReferences),
          Unit,
          PrefetchHooks Function({bool lang, bool courseProgressRefs})
        > {
  $$UnitsTableTableManager(_$Database db, $UnitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UnitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UnitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UnitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> orderId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String> newTags = const Value.absent(),
                Value<String> newSentences = const Value.absent(),
                Value<String> exampleSentences = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UnitsCompanion(
                orderId: orderId,
                name: name,
                id: id,
                lang: lang,
                newTags: newTags,
                newSentences: newSentences,
                exampleSentences: exampleSentences,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int orderId,
                required String name,
                required String id,
                required String lang,
                required String newTags,
                required String newSentences,
                required String exampleSentences,
                Value<int> rowid = const Value.absent(),
              }) => UnitsCompanion.insert(
                orderId: orderId,
                name: name,
                id: id,
                lang: lang,
                newTags: newTags,
                newSentences: newSentences,
                exampleSentences: exampleSentences,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UnitsTable, Unit>(table),
                  $$UnitsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lang = false, courseProgressRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (courseProgressRefs) db.courseProgress,
              ],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (lang) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lang,
                                referencedTable: $$UnitsTableReferences
                                    ._langTable(db),
                                referencedColumn: $$UnitsTableReferences
                                    ._langTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (courseProgressRefs)
                    await $_getPrefetchedDataByColumns<
                      Unit,
                      $UnitsTable,
                      CourseProgressData,
                      $CourseProgressTable
                    >(
                      currentTable: table,
                      referencedTable: $$UnitsTableReferences
                          ._courseProgressRefsTable(db),
                      managerFromTypedResult: (p0) => $$UnitsTableReferences(
                        db,
                        table,
                        p0,
                      ).courseProgressRefs,
                      currentColumn: 'id',
                      referencedColumn: 'current_unit',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$UnitsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $UnitsTable,
      Unit,
      $$UnitsTableFilterComposer,
      $$UnitsTableOrderingComposer,
      $$UnitsTableAnnotationComposer,
      $$UnitsTableCreateCompanionBuilder,
      $$UnitsTableUpdateCompanionBuilder,
      (Unit, $$UnitsTableReferences),
      Unit,
      PrefetchHooks Function({bool lang, bool courseProgressRefs})
    >;
typedef $$CourseProgressTableCreateCompanionBuilder =
    CourseProgressCompanion Function({
      Value<int> id,
      required String lang,
      Value<String?> currentUnit,
      Value<String?> schedulerState,
    });
typedef $$CourseProgressTableUpdateCompanionBuilder =
    CourseProgressCompanion Function({
      Value<int> id,
      Value<String> lang,
      Value<String?> currentUnit,
      Value<String?> schedulerState,
    });

final class $$CourseProgressTableReferences
    extends
        BaseReferences<_$Database, $CourseProgressTable, CourseProgressData> {
  $$CourseProgressTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SupportedLanguagesTable _langTable(_$Database db) => db
      .supportedLanguages
      .createAlias('courseprogress__lang__supportedlanguage__id');

  $$SupportedLanguagesTableProcessedTableManager get lang {
    final $_column = $_itemColumn<String>('lang')!;

    final manager = $$SupportedLanguagesTableTableManager(
      $_db,
      $_db.supportedLanguages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_langTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UnitsTable _currentUnitTable(_$Database db) =>
      db.units.createAlias('courseprogress__current_unit__unit__id');

  $$UnitsTableProcessedTableManager? get currentUnit {
    final $_column = $_itemColumn<String>('current_unit');
    if ($_column == null) return null;
    final manager = $$UnitsTableTableManager(
      $_db,
      $_db.units,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_currentUnitTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CourseProgressTableFilterComposer
    extends Composer<_$Database, $CourseProgressTable> {
  $$CourseProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get schedulerState => $composableBuilder(
    column: $table.schedulerState,
    builder: (column) => ColumnFilters(column),
  );

  $$SupportedLanguagesTableFilterComposer get lang {
    final $$SupportedLanguagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lang,
      referencedTable: $db.supportedLanguages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupportedLanguagesTableFilterComposer(
            $db: $db,
            $table: $db.supportedLanguages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnitsTableFilterComposer get currentUnit {
    final $$UnitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.currentUnit,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableFilterComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseProgressTableOrderingComposer
    extends Composer<_$Database, $CourseProgressTable> {
  $$CourseProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get schedulerState => $composableBuilder(
    column: $table.schedulerState,
    builder: (column) => ColumnOrderings(column),
  );

  $$SupportedLanguagesTableOrderingComposer get lang {
    final $$SupportedLanguagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lang,
      referencedTable: $db.supportedLanguages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupportedLanguagesTableOrderingComposer(
            $db: $db,
            $table: $db.supportedLanguages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnitsTableOrderingComposer get currentUnit {
    final $$UnitsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.currentUnit,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableOrderingComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseProgressTableAnnotationComposer
    extends Composer<_$Database, $CourseProgressTable> {
  $$CourseProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get schedulerState => $composableBuilder(
    column: $table.schedulerState,
    builder: (column) => column,
  );

  $$SupportedLanguagesTableAnnotationComposer get lang {
    final $$SupportedLanguagesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.lang,
          referencedTable: $db.supportedLanguages,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SupportedLanguagesTableAnnotationComposer(
                $db: $db,
                $table: $db.supportedLanguages,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$UnitsTableAnnotationComposer get currentUnit {
    final $$UnitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.currentUnit,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableAnnotationComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseProgressTableTableManager
    extends
        RootTableManager<
          _$Database,
          $CourseProgressTable,
          CourseProgressData,
          $$CourseProgressTableFilterComposer,
          $$CourseProgressTableOrderingComposer,
          $$CourseProgressTableAnnotationComposer,
          $$CourseProgressTableCreateCompanionBuilder,
          $$CourseProgressTableUpdateCompanionBuilder,
          (CourseProgressData, $$CourseProgressTableReferences),
          CourseProgressData,
          PrefetchHooks Function({bool lang, bool currentUnit})
        > {
  $$CourseProgressTableTableManager(_$Database db, $CourseProgressTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String?> currentUnit = const Value.absent(),
                Value<String?> schedulerState = const Value.absent(),
              }) => CourseProgressCompanion(
                id: id,
                lang: lang,
                currentUnit: currentUnit,
                schedulerState: schedulerState,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String lang,
                Value<String?> currentUnit = const Value.absent(),
                Value<String?> schedulerState = const Value.absent(),
              }) => CourseProgressCompanion.insert(
                id: id,
                lang: lang,
                currentUnit: currentUnit,
                schedulerState: schedulerState,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CourseProgressTable, CourseProgressData>(table),
                  $$CourseProgressTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lang = false, currentUnit = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (lang) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.lang,
                                referencedTable: $$CourseProgressTableReferences
                                    ._langTable(db),
                                referencedColumn:
                                    $$CourseProgressTableReferences
                                        ._langTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (currentUnit) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.currentUnit,
                                referencedTable: $$CourseProgressTableReferences
                                    ._currentUnitTable(db),
                                referencedColumn:
                                    $$CourseProgressTableReferences
                                        ._currentUnitTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CourseProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $CourseProgressTable,
      CourseProgressData,
      $$CourseProgressTableFilterComposer,
      $$CourseProgressTableOrderingComposer,
      $$CourseProgressTableAnnotationComposer,
      $$CourseProgressTableCreateCompanionBuilder,
      $$CourseProgressTableUpdateCompanionBuilder,
      (CourseProgressData, $$CourseProgressTableReferences),
      CourseProgressData,
      PrefetchHooks Function({bool lang, bool currentUnit})
    >;
typedef $$DictionaryEntriesTableCreateCompanionBuilder =
    DictionaryEntriesCompanion Function({
      required String word,
      required String lang,
      required String translation,
      Value<int> rowid,
    });
typedef $$DictionaryEntriesTableUpdateCompanionBuilder =
    DictionaryEntriesCompanion Function({
      Value<String> word,
      Value<String> lang,
      Value<String> translation,
      Value<int> rowid,
    });

class $$DictionaryEntriesTableFilterComposer
    extends Composer<_$Database, $DictionaryEntriesTable> {
  $$DictionaryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DictionaryEntriesTableOrderingComposer
    extends Composer<_$Database, $DictionaryEntriesTable> {
  $$DictionaryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DictionaryEntriesTableAnnotationComposer
    extends Composer<_$Database, $DictionaryEntriesTable> {
  $$DictionaryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );
}

class $$DictionaryEntriesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $DictionaryEntriesTable,
          DictionaryEntry,
          $$DictionaryEntriesTableFilterComposer,
          $$DictionaryEntriesTableOrderingComposer,
          $$DictionaryEntriesTableAnnotationComposer,
          $$DictionaryEntriesTableCreateCompanionBuilder,
          $$DictionaryEntriesTableUpdateCompanionBuilder,
          (
            DictionaryEntry,
            BaseReferences<
              _$Database,
              $DictionaryEntriesTable,
              DictionaryEntry
            >,
          ),
          DictionaryEntry,
          PrefetchHooks Function()
        > {
  $$DictionaryEntriesTableTableManager(
    _$Database db,
    $DictionaryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DictionaryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DictionaryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DictionaryEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> word = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String> translation = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DictionaryEntriesCompanion(
                word: word,
                lang: lang,
                translation: translation,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String word,
                required String lang,
                required String translation,
                Value<int> rowid = const Value.absent(),
              }) => DictionaryEntriesCompanion.insert(
                word: word,
                lang: lang,
                translation: translation,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DictionaryEntriesTable, DictionaryEntry>(table),
                  BaseReferences<
                    _$Database,
                    $DictionaryEntriesTable,
                    DictionaryEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DictionaryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $DictionaryEntriesTable,
      DictionaryEntry,
      $$DictionaryEntriesTableFilterComposer,
      $$DictionaryEntriesTableOrderingComposer,
      $$DictionaryEntriesTableAnnotationComposer,
      $$DictionaryEntriesTableCreateCompanionBuilder,
      $$DictionaryEntriesTableUpdateCompanionBuilder,
      (
        DictionaryEntry,
        BaseReferences<_$Database, $DictionaryEntriesTable, DictionaryEntry>,
      ),
      DictionaryEntry,
      PrefetchHooks Function()
    >;
typedef $$LikedSentencesTableCreateCompanionBuilder =
    LikedSentencesCompanion Function({
      required String sentenceId,
      required DateTime date,
      Value<int> rowid,
    });
typedef $$LikedSentencesTableUpdateCompanionBuilder =
    LikedSentencesCompanion Function({
      Value<String> sentenceId,
      Value<DateTime> date,
      Value<int> rowid,
    });

final class $$LikedSentencesTableReferences
    extends BaseReferences<_$Database, $LikedSentencesTable, LikedSentence> {
  $$LikedSentencesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SentencesTable _sentenceIdTable(_$Database db) =>
      db.sentences.createAlias('likedsentence__sentence_id__sentence__id');

  $$SentencesTableProcessedTableManager get sentenceId {
    final $_column = $_itemColumn<String>('sentence_id')!;

    final manager = $$SentencesTableTableManager(
      $_db,
      $_db.sentences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sentenceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LikedSentencesTableFilterComposer
    extends Composer<_$Database, $LikedSentencesTable> {
  $$LikedSentencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  $$SentencesTableFilterComposer get sentenceId {
    final $$SentencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceId,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableFilterComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LikedSentencesTableOrderingComposer
    extends Composer<_$Database, $LikedSentencesTable> {
  $$LikedSentencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  $$SentencesTableOrderingComposer get sentenceId {
    final $$SentencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceId,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableOrderingComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LikedSentencesTableAnnotationComposer
    extends Composer<_$Database, $LikedSentencesTable> {
  $$LikedSentencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  $$SentencesTableAnnotationComposer get sentenceId {
    final $$SentencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceId,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableAnnotationComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LikedSentencesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $LikedSentencesTable,
          LikedSentence,
          $$LikedSentencesTableFilterComposer,
          $$LikedSentencesTableOrderingComposer,
          $$LikedSentencesTableAnnotationComposer,
          $$LikedSentencesTableCreateCompanionBuilder,
          $$LikedSentencesTableUpdateCompanionBuilder,
          (LikedSentence, $$LikedSentencesTableReferences),
          LikedSentence,
          PrefetchHooks Function({bool sentenceId})
        > {
  $$LikedSentencesTableTableManager(_$Database db, $LikedSentencesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LikedSentencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LikedSentencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LikedSentencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sentenceId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LikedSentencesCompanion(
                sentenceId: sentenceId,
                date: date,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sentenceId,
                required DateTime date,
                Value<int> rowid = const Value.absent(),
              }) => LikedSentencesCompanion.insert(
                sentenceId: sentenceId,
                date: date,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LikedSentencesTable, LikedSentence>(table),
                  $$LikedSentencesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sentenceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sentenceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sentenceId,
                                referencedTable: $$LikedSentencesTableReferences
                                    ._sentenceIdTable(db),
                                referencedColumn:
                                    $$LikedSentencesTableReferences
                                        ._sentenceIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LikedSentencesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $LikedSentencesTable,
      LikedSentence,
      $$LikedSentencesTableFilterComposer,
      $$LikedSentencesTableOrderingComposer,
      $$LikedSentencesTableAnnotationComposer,
      $$LikedSentencesTableCreateCompanionBuilder,
      $$LikedSentencesTableUpdateCompanionBuilder,
      (LikedSentence, $$LikedSentencesTableReferences),
      LikedSentence,
      PrefetchHooks Function({bool sentenceId})
    >;
typedef $$LearnedSentencesTableCreateCompanionBuilder =
    LearnedSentencesCompanion Function({
      required String sentenceKey,
      Value<int> rowid,
    });
typedef $$LearnedSentencesTableUpdateCompanionBuilder =
    LearnedSentencesCompanion Function({
      Value<String> sentenceKey,
      Value<int> rowid,
    });

final class $$LearnedSentencesTableReferences
    extends
        BaseReferences<_$Database, $LearnedSentencesTable, LearnedSentence> {
  $$LearnedSentencesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SentencesTable _sentenceKeyTable(_$Database db) =>
      db.sentences.createAlias('learnedsentence__sentence_key__sentence__id');

  $$SentencesTableProcessedTableManager get sentenceKey {
    final $_column = $_itemColumn<String>('sentence_key')!;

    final manager = $$SentencesTableTableManager(
      $_db,
      $_db.sentences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sentenceKeyTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LearnedSentencesTableFilterComposer
    extends Composer<_$Database, $LearnedSentencesTable> {
  $$LearnedSentencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SentencesTableFilterComposer get sentenceKey {
    final $$SentencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceKey,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableFilterComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LearnedSentencesTableOrderingComposer
    extends Composer<_$Database, $LearnedSentencesTable> {
  $$LearnedSentencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SentencesTableOrderingComposer get sentenceKey {
    final $$SentencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceKey,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableOrderingComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LearnedSentencesTableAnnotationComposer
    extends Composer<_$Database, $LearnedSentencesTable> {
  $$LearnedSentencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SentencesTableAnnotationComposer get sentenceKey {
    final $$SentencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sentenceKey,
      referencedTable: $db.sentences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SentencesTableAnnotationComposer(
            $db: $db,
            $table: $db.sentences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LearnedSentencesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $LearnedSentencesTable,
          LearnedSentence,
          $$LearnedSentencesTableFilterComposer,
          $$LearnedSentencesTableOrderingComposer,
          $$LearnedSentencesTableAnnotationComposer,
          $$LearnedSentencesTableCreateCompanionBuilder,
          $$LearnedSentencesTableUpdateCompanionBuilder,
          (LearnedSentence, $$LearnedSentencesTableReferences),
          LearnedSentence,
          PrefetchHooks Function({bool sentenceKey})
        > {
  $$LearnedSentencesTableTableManager(
    _$Database db,
    $LearnedSentencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LearnedSentencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LearnedSentencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LearnedSentencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sentenceKey = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LearnedSentencesCompanion(
                sentenceKey: sentenceKey,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sentenceKey,
                Value<int> rowid = const Value.absent(),
              }) => LearnedSentencesCompanion.insert(
                sentenceKey: sentenceKey,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LearnedSentencesTable, LearnedSentence>(table),
                  $$LearnedSentencesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sentenceKey = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sentenceKey) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sentenceKey,
                                referencedTable:
                                    $$LearnedSentencesTableReferences
                                        ._sentenceKeyTable(db),
                                referencedColumn:
                                    $$LearnedSentencesTableReferences
                                        ._sentenceKeyTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LearnedSentencesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $LearnedSentencesTable,
      LearnedSentence,
      $$LearnedSentencesTableFilterComposer,
      $$LearnedSentencesTableOrderingComposer,
      $$LearnedSentencesTableAnnotationComposer,
      $$LearnedSentencesTableCreateCompanionBuilder,
      $$LearnedSentencesTableUpdateCompanionBuilder,
      (LearnedSentence, $$LearnedSentencesTableReferences),
      LearnedSentence,
      PrefetchHooks Function({bool sentenceKey})
    >;
typedef $$TagCardsTableCreateCompanionBuilder =
    TagCardsCompanion Function({
      required String tag,
      required DateTime due,
      required String cardJson,
      required bool isNew,
      Value<int> rowid,
    });
typedef $$TagCardsTableUpdateCompanionBuilder =
    TagCardsCompanion Function({
      Value<String> tag,
      Value<DateTime> due,
      Value<String> cardJson,
      Value<bool> isNew,
      Value<int> rowid,
    });

class $$TagCardsTableFilterComposer
    extends Composer<_$Database, $TagCardsTable> {
  $$TagCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get due => $composableBuilder(
    column: $table.due,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardJson => $composableBuilder(
    column: $table.cardJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isNew => $composableBuilder(
    column: $table.isNew,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TagCardsTableOrderingComposer
    extends Composer<_$Database, $TagCardsTable> {
  $$TagCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get due => $composableBuilder(
    column: $table.due,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardJson => $composableBuilder(
    column: $table.cardJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isNew => $composableBuilder(
    column: $table.isNew,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TagCardsTableAnnotationComposer
    extends Composer<_$Database, $TagCardsTable> {
  $$TagCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => column);

  GeneratedColumn<String> get cardJson =>
      $composableBuilder(column: $table.cardJson, builder: (column) => column);

  GeneratedColumn<bool> get isNew =>
      $composableBuilder(column: $table.isNew, builder: (column) => column);
}

class $$TagCardsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $TagCardsTable,
          TagCard,
          $$TagCardsTableFilterComposer,
          $$TagCardsTableOrderingComposer,
          $$TagCardsTableAnnotationComposer,
          $$TagCardsTableCreateCompanionBuilder,
          $$TagCardsTableUpdateCompanionBuilder,
          (TagCard, BaseReferences<_$Database, $TagCardsTable, TagCard>),
          TagCard,
          PrefetchHooks Function()
        > {
  $$TagCardsTableTableManager(_$Database db, $TagCardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> tag = const Value.absent(),
                Value<DateTime> due = const Value.absent(),
                Value<String> cardJson = const Value.absent(),
                Value<bool> isNew = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TagCardsCompanion(
                tag: tag,
                due: due,
                cardJson: cardJson,
                isNew: isNew,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String tag,
                required DateTime due,
                required String cardJson,
                required bool isNew,
                Value<int> rowid = const Value.absent(),
              }) => TagCardsCompanion.insert(
                tag: tag,
                due: due,
                cardJson: cardJson,
                isNew: isNew,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TagCardsTable, TagCard>(table),
                  BaseReferences<_$Database, $TagCardsTable, TagCard>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TagCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $TagCardsTable,
      TagCard,
      $$TagCardsTableFilterComposer,
      $$TagCardsTableOrderingComposer,
      $$TagCardsTableAnnotationComposer,
      $$TagCardsTableCreateCompanionBuilder,
      $$TagCardsTableUpdateCompanionBuilder,
      (TagCard, BaseReferences<_$Database, $TagCardsTable, TagCard>),
      TagCard,
      PrefetchHooks Function()
    >;
typedef $$LicensesTableCreateCompanionBuilder =
    LicensesCompanion Function({
      Value<int> id,
      required String licenseText,
      Value<String> use,
    });
typedef $$LicensesTableUpdateCompanionBuilder =
    LicensesCompanion Function({
      Value<int> id,
      Value<String> licenseText,
      Value<String> use,
    });

class $$LicensesTableFilterComposer
    extends Composer<_$Database, $LicensesTable> {
  $$LicensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseText => $composableBuilder(
    column: $table.licenseText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get use => $composableBuilder(
    column: $table.use,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LicensesTableOrderingComposer
    extends Composer<_$Database, $LicensesTable> {
  $$LicensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseText => $composableBuilder(
    column: $table.licenseText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get use => $composableBuilder(
    column: $table.use,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LicensesTableAnnotationComposer
    extends Composer<_$Database, $LicensesTable> {
  $$LicensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get licenseText => $composableBuilder(
    column: $table.licenseText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get use =>
      $composableBuilder(column: $table.use, builder: (column) => column);
}

class $$LicensesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $LicensesTable,
          License,
          $$LicensesTableFilterComposer,
          $$LicensesTableOrderingComposer,
          $$LicensesTableAnnotationComposer,
          $$LicensesTableCreateCompanionBuilder,
          $$LicensesTableUpdateCompanionBuilder,
          (License, BaseReferences<_$Database, $LicensesTable, License>),
          License,
          PrefetchHooks Function()
        > {
  $$LicensesTableTableManager(_$Database db, $LicensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LicensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LicensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LicensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> licenseText = const Value.absent(),
                Value<String> use = const Value.absent(),
              }) =>
                  LicensesCompanion(id: id, licenseText: licenseText, use: use),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String licenseText,
                Value<String> use = const Value.absent(),
              }) => LicensesCompanion.insert(
                id: id,
                licenseText: licenseText,
                use: use,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LicensesTable, License>(table),
                  BaseReferences<_$Database, $LicensesTable, License>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LicensesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $LicensesTable,
      License,
      $$LicensesTableFilterComposer,
      $$LicensesTableOrderingComposer,
      $$LicensesTableAnnotationComposer,
      $$LicensesTableCreateCompanionBuilder,
      $$LicensesTableUpdateCompanionBuilder,
      (License, BaseReferences<_$Database, $LicensesTable, License>),
      License,
      PrefetchHooks Function()
    >;

class $DatabaseManager {
  final _$Database _db;
  $DatabaseManager(this._db);
  $$SentencesTableTableManager get sentences =>
      $$SentencesTableTableManager(_db, _db.sentences);
  $$SentenceTagsTableTableManager get sentenceTags =>
      $$SentenceTagsTableTableManager(_db, _db.sentenceTags);
  $$SentenceTranslationLinksTableTableManager get sentenceTranslationLinks =>
      $$SentenceTranslationLinksTableTableManager(
        _db,
        _db.sentenceTranslationLinks,
      );
  $$SupportedLanguagesTableTableManager get supportedLanguages =>
      $$SupportedLanguagesTableTableManager(_db, _db.supportedLanguages);
  $$UnitsTableTableManager get units =>
      $$UnitsTableTableManager(_db, _db.units);
  $$CourseProgressTableTableManager get courseProgress =>
      $$CourseProgressTableTableManager(_db, _db.courseProgress);
  $$DictionaryEntriesTableTableManager get dictionaryEntries =>
      $$DictionaryEntriesTableTableManager(_db, _db.dictionaryEntries);
  $$LikedSentencesTableTableManager get likedSentences =>
      $$LikedSentencesTableTableManager(_db, _db.likedSentences);
  $$LearnedSentencesTableTableManager get learnedSentences =>
      $$LearnedSentencesTableTableManager(_db, _db.learnedSentences);
  $$TagCardsTableTableManager get tagCards =>
      $$TagCardsTableTableManager(_db, _db.tagCards);
  $$LicensesTableTableManager get licenses =>
      $$LicensesTableTableManager(_db, _db.licenses);
}
