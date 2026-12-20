import "dart:io";

import "package:drift/drift.dart";
import "package:drift_flutter/drift_flutter.dart";
import "package:path_provider/path_provider.dart";

part "database.g.dart";

class CurrentLanguageDeletionException implements Exception {
  final String language;

  const CurrentLanguageDeletionException(this.language);

  @override
  String toString() =>
      'Cannot delete language "$language" while it is the current progress language';
}

class Sentences extends Table {
  @override
  String get tableName => "sentence";

  TextColumn get id => text()();

  TextColumn get content => text()();

  TextColumn get author => text()();

  TextColumn get lang => text().withDefault(const Constant("epo"))();

  @override
  Set<Column> get primaryKey => {id};
}

class SentenceTags extends Table {
  @override
  String get tableName => "sentencetag";

  TextColumn get sentenceKey => text().references(Sentences, #id)();

  TextColumn get tag => text()();

  @override
  Set<Column> get primaryKey => {sentenceKey, tag};
}

class SentenceTranslationLinks extends Table {
  @override
  String get tableName => "sentencetranslationlink";

  TextColumn get sentenceId => text().references(Sentences, #id)();

  TextColumn get translationId => text().references(Sentences, #id)();

  @override
  Set<Column> get primaryKey => {sentenceId, translationId};
}

class SupportedLanguages extends Table {
  @override
  String get tableName => "supportedlanguage";

  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get version => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class Units extends Table {
  @override
  String get tableName => "unit";

  IntColumn get orderId => integer()();

  TextColumn get name => text()();

  TextColumn get id => text().unique()();

  TextColumn get lang => text().references(SupportedLanguages, #id)();

  TextColumn get newTags => text()();

  TextColumn get newSentences => text()();

  TextColumn get exampleSentences => text()();

  @override
  Set<Column> get primaryKey => {id, lang};
}

class DictionaryEntries extends Table {
  @override
  String get tableName => "dictionaryentry";

  TextColumn get word => text()();

  TextColumn get lang => text()();

  TextColumn get translation => text()();

  @override
  Set<Column> get primaryKey => {word, lang, translation};
}

class CourseProgress extends Table {
  @override
  String? get tableName => "courseprogress";

  IntColumn get id => integer()
      .withDefault(const Constant(1))
      .check(const CustomExpression<bool>("id = 1"))();

  TextColumn get lang => text().references(SupportedLanguages, #id)();

  TextColumn get currentUnit => text().nullable().references(Units, #id)();

  TextColumn get schedulerState => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LikedSentences extends Table {
  @override
  String? get tableName => "likedsentence";

  TextColumn get sentenceId => text().references(Sentences, #id)();

  DateTimeColumn get date => dateTime()();

  @override
  Set<Column> get primaryKey => {sentenceId};
}

class TagCards extends Table {
  @override
  String? get tableName => "tagcard";

  TextColumn get tag => text()();

  DateTimeColumn get due => dateTime()();

  TextColumn get cardJson => text()();

  BoolColumn get isNew => boolean().named("new")();

  @override
  Set<Column<Object>>? get primaryKey => {tag};
}

class LearnedSentences extends Table {
  @override
  String get tableName => "learnedsentence";

  TextColumn get sentenceKey => text().references(Sentences, #id)();

  @override
  Set<Column> get primaryKey => {sentenceKey};
}

class Licenses extends Table {
  @override
  String get tableName => "licence";

  IntColumn get id => integer()();

  TextColumn get licenseText => text().named("text")();

  TextColumn get use => text().withDefault(Constant("Lernilo Content"))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Sentences,
    SentenceTags,
    SentenceTranslationLinks,
    SupportedLanguages,
    Units,
    CourseProgress,
    DictionaryEntries,
    LikedSentences,
    LearnedSentences,
    TagCards,
    Licenses,
  ],
)
class Database extends _$Database {
  Database()
    : super(
        driftDatabase(
          name: "lernilo",
          native: const DriftNativeOptions(
            databaseDirectory: getApplicationSupportDirectory,
          ),
        ),
      );

  @override
  int get schemaVersion => 1;

  Future<CourseProgressData> getOrCreateCourseProgress({
    String defaultLanguage = "deu",
  }) async {
    final existing = await select(courseProgress).getSingleOrNull();
    if (existing != null) return existing;

    await into(courseProgress).insertOnConflictUpdate(
      CourseProgressCompanion.insert(
        id: const Value(1),
        lang: defaultLanguage, // TODO: make field default
        currentUnit: const Value.absent(),
      ),
    );
    return await select(courseProgress).getSingle();
  }

  Future<void> importCourseDatabase(
    File sourceFile,
    String lang,
    String version,
  ) async {
    if (!await sourceFile.exists()) {
      throw FileSystemException(
        "Course database does not exist",
        sourceFile.path,
      );
    }

    final handle = await sourceFile.open();
    late final List<int> header;
    try {
      header = await handle.read(16);
    } finally {
      await handle.close();
    }

    if (String.fromCharCodes(header) != "SQLite format 3\u0000") {
      throw FormatException("Invalid SQLite database: ${sourceFile.path}");
    }

    await customStatement("ATTACH DATABASE ? AS course_import", [
      sourceFile.path,
    ]);

    // TODO: update course import
    try {
      await transaction(() async {
        final progress = await select(courseProgress).getSingleOrNull();
        final preservedCurrentUnit = progress?.lang == lang
            ? progress?.currentUnit
            : null;
        if (preservedCurrentUnit != null) {
          await (update(courseProgress)..where((row) => row.id.equals(1)))
              .write(const CourseProgressCompanion(currentUnit: Value(null)));
        }

        // Check for schema errors before changing the app database
        await customSelect(
          "SELECT id, content, author, lang FROM course_import.sentence LIMIT 0",
        ).get();
        await customSelect(
          "SELECT sentence_key, tag FROM course_import.sentencetag LIMIT 0",
        ).get();
        await customSelect(
          "SELECT sentence_id, translation_id "
          "FROM course_import.sentencetranslationlink LIMIT 0",
        ).get();
        await customSelect(
          "SELECT id, name FROM course_import.supportedlanguage LIMIT 0",
        ).get();
        await customSelect(
          "SELECT order_id, name, id, lang, new_tags, new_sentences, "
          "example_sentences FROM course_import.unit LIMIT 0",
        ).get();
        await customSelect(
          "SELECT word, lang, translation "
          "FROM course_import.dictionaryentry LIMIT 0",
        ).get();

        // Delete existing data related to `lang`
        await customStatement(
          "DELETE FROM sentencetranslationlink WHERE "
          "sentence_id IN (SELECT id FROM course_import.sentence) OR "
          "translation_id IN (SELECT id FROM course_import.sentence)",
        );
        await customStatement(
          "DELETE FROM sentencetag "
          "WHERE sentence_key IN (SELECT id FROM sentence WHERE lang=?)",
          [lang],
        );
        await customStatement("DELETE FROM unit WHERE lang=?", [lang]);
        await customStatement("DELETE FROM sentence WHERE lang=?", [lang]);
        await customStatement("DELETE FROM dictionaryentry WHERE lang=?", [
          lang,
        ]);
        // Insert new data
        await customStatement(
          "INSERT INTO supportedlanguage (id, name, version) "
          "SELECT id, name, ? FROM course_import.supportedlanguage WHERE 1 "
          "ON CONFLICT(id) "
          "DO UPDATE SET name=excluded.name, version=?",
          [version, version],
        );
        await customStatement(
          "INSERT INTO sentence (id, content, author, lang) "
          "SELECT id, content, author, lang FROM course_import.sentence WHERE 1 "
          "ON CONFLICT(id) DO UPDATE SET "
          "content=excluded.content, author=excluded.author, lang=excluded.lang",
        );
        await customStatement(
          "INSERT INTO unit "
          "(order_id, name, id, lang, new_tags, new_sentences, "
          "example_sentences) "
          "SELECT order_id, name, id, lang, new_tags, new_sentences, "
          "example_sentences FROM course_import.unit",
        );
        await customStatement(
          "INSERT INTO sentencetag (sentence_key, tag) "
          "SELECT sentence_key, tag FROM course_import.sentencetag WHERE 1 "
          "ON CONFLICT(sentence_key, tag) DO NOTHING",
        );
        await customStatement(
          "INSERT INTO sentencetranslationlink (sentence_id, translation_id) "
          "SELECT DISTINCT sentence_id, translation_id "
          "FROM course_import.sentencetranslationlink",
        );
        await customStatement(
          "INSERT INTO dictionaryentry (word, lang, translation) "
          "SELECT word, lang, translation FROM course_import.dictionaryentry",
        );
        await customStatement(
          "INSERT INTO licence (id, text) "
          "SELECT id, text FROM course_import.licence WHERE 1 "
          "ON CONFLICT(id) DO NOTHING",
        );

        if (preservedCurrentUnit != null) {
          final replacementUnit =
              await (select(units)..where(
                    (unit) =>
                        unit.id.equals(preservedCurrentUnit) &
                        unit.lang.equals(lang),
                  ))
                  .getSingleOrNull();
          if (replacementUnit != null) {
            await (update(
              courseProgress,
            )..where((row) => row.id.equals(1))).write(
              CourseProgressCompanion(currentUnit: Value(preservedCurrentUnit)),
            );
          }
        }
      });
    } finally {
      await customStatement("DETACH DATABASE course_import");
    }
  }

  Future<void> deleteLanguage(String lang) async {
    await transaction(() async {
      final progress = await select(courseProgress).getSingleOrNull();
      if (progress?.lang == lang) {
        throw CurrentLanguageDeletionException(lang);
      }

      await customStatement(
        "DELETE FROM sentencetranslationlink WHERE "
        "sentence_id IN (SELECT id FROM sentence WHERE lang=?) OR "
        "translation_id IN (SELECT id FROM sentence WHERE lang=?)",
        [lang, lang],
      );
      await customStatement(
        "DELETE FROM sentencetag "
        "WHERE sentence_key IN (SELECT id FROM sentence WHERE lang=?)",
        [lang],
      );
      await customStatement(
        "DELETE FROM likedsentence "
        "WHERE sentence_id IN ("
        "SELECT id FROM sentence WHERE lang=? "
        "AND id NOT IN (SELECT sentence_key FROM learnedsentence)"
        ")",
        [lang],
      );
      await customStatement(
        "DELETE FROM sentence WHERE lang=? "
        "AND id NOT IN (SELECT sentence_key FROM learnedsentence)",
        [lang],
      );
      await customStatement("DELETE FROM unit WHERE lang=?", [lang]);
      await customStatement("DELETE FROM dictionaryentry WHERE lang=?", [lang]);
      await customStatement("DELETE FROM supportedlanguage WHERE id=?", [lang]);
    });
  }
}
