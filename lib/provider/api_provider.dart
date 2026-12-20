import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database.dart';
import '../models/course.dart';
import '../models/practice.dart';
import '../models/practice_questions.dart';
import '../services/practice_service.dart';
import '../shared_config.dart';
import '../util.dart';

class APIProvider extends ChangeNotifier {
  bool isLoading = true;

  List<SupportedLanguage> supportedLanguages = [];
  Course? course;

  bool isPracticeRunning = false;
  PracticeQuestionMessage? currentPracticeQuestion;
  PracticeFinishMessage? finishMessage;
  String? practiceError;

  List<String> likedSentences = [];

  final PracticeService practiceService = const PracticeService();

  final Database database;

  APIProvider({required this.database}) {
    _startup();
  }

  void _startLoading() {
    isLoading = true;
    notifyListeners();
  }

  void _stopLoading() {
    isLoading = false;
    notifyListeners();
  }

  Future<List<SupportedLanguage>> getSupportedLanguages() async {
    return await database.select(database.supportedLanguages).get();
  }

  String getLanguageName(String langCode) {
    final lang = supportedLanguages
        .where((lang) => lang.id == langCode)
        .firstOrNull;

    return lang == null ? "[$langCode]" : lang.name;
  }

  Future<List<Sentence>> getSentenceInformation(List<String> ids) async {
    return await (database.select(
      database.sentences,
    )..where((s) => s.id.isIn(ids))).get();
  }

  Future<Map<String, Sentence>> getTranslations(
    List<String> ids,
    String lang,
  ) async {
    // 1. select links in `lang`
    final rows =
        await (database.select(database.sentenceTranslationLinks).join([
              innerJoin(
                database.sentences,
                database.sentences.id.equalsExp(
                  database.sentenceTranslationLinks.translationId,
                ),
              ),
            ])..where(
              database.sentenceTranslationLinks.sentenceId.isIn(ids) &
                  (database.sentences.lang.equals(lang) |
                      database.sentences.lang.equals("epo")),
            ))
            .get();

    // 2. select 1 translation id per given sentence id
    final candidates = <String, List<String>>{};

    for (final row in rows) {
      final link = row.readTable(database.sentenceTranslationLinks);

      (candidates[link.sentenceId] ??= []).add(link.translationId);
    }

    final selected = {
      for (final sentenceId in candidates.keys.toList()..sort())
        sentenceId: getRandomElement(candidates[sentenceId]!, seed: 42)!,
    };

    // 3. load translations
    final translations = await (database.select(
      database.sentences,
    )..where((s) => s.id.isIn(selected.values.toSet()))).get();

    final translationById = {
      for (final translation in translations) translation.id: translation,
    };

    return {
      for (final entry in selected.entries)
        if (translationById.containsKey(entry.value))
          entry.key: translationById[entry.value]!,
    };
  }

  Future<List<Sentence>> getSentences(int limit, String? afterId) async {
    final query = database.select(database.sentences)
      ..orderBy([(s) => OrderingTerm.asc(s.id)])
      ..limit(limit);
    if (afterId != null) {
      query.where((s) => s.id.isBiggerThanValue(afterId));
    }

    return (await query.get()).toList();
  }

  Future<Course> getCourse() async {
    final progress = await database.getOrCreateCourseProgress();
    final loadedUnits = await (database.select(
      database.units,
    )..where((u) => u.lang.equals(progress.lang))).get();

    late final int current;
    if (progress.currentUnit == null) {
      current = 0;
    } else {
      current = max(
        0,
        loadedUnits.indexWhere((u) => u.id == progress.currentUnit),
      );
    }

    return Course(
      units: loadedUnits,
      currentUnitIndex: current,
      lang: progress.lang,
    );
  }

  Future<void> _startup() async {
    _startLoading();
    supportedLanguages = await getSupportedLanguages();

    await refreshCourse(notify: false);
    await refreshLikedSentences(notify: false);
    _stopLoading();
  }

  Future<void> refreshCourse({bool notify = true}) async {
    course = await getCourse();
    if (notify) {
      notifyListeners();
    }
  }

  void resetPracticeState() {
    isPracticeRunning = false;
    currentPracticeQuestion = null;
    finishMessage = null;
    practiceError = null;
  }

  Future<void> startPracticeSession({
    required FutureOr<dynamic> Function(PracticeQuestion question)
    answerForQuestion,
    FutureOr<void> Function(PracticeFeedbackMessage message)? onFeedback,
  }) async {
    resetPracticeState();
    isPracticeRunning = true;
    notifyListeners();

    try {
      await practiceService.run(
        database,
        answerForQuestion: answerForQuestion,
        onQuestion: (message) {
          currentPracticeQuestion = message;
          notifyListeners();
        },
        onFeedback: (message) async {
          await onFeedback?.call(message);
        },
        onFinished: (message) {
          finishMessage = message;
          isPracticeRunning = false;
          notifyListeners();
        },
      );
    } catch (e) {
      practiceError = e.toString();
      isPracticeRunning = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<List<String>> getLikedSentences() async {
    final query = database.selectOnly(database.likedSentences)
      ..addColumns([database.likedSentences.sentenceId]);

    return (await query.get())
        .map((row) => row.read(database.likedSentences.sentenceId)!)
        .toList();
  }

  Future<void> refreshLikedSentences({bool notify = true}) async {
    likedSentences = await getLikedSentences();

    if (notify) {
      notifyListeners();
    }
  }

  Future<void> addLikedSentence(String sentenceId) async {
    await database
        .into(database.likedSentences)
        .insert(
          LikedSentencesCompanion.insert(
            sentenceId: sentenceId,
            date: DateTime.now(),
          ),
        );
  }

  Future<void> deleteLikedSentence(String sentenceId) async {
    await (database.delete(
      database.likedSentences,
    )..where((like) => like.sentenceId.equals(sentenceId))).go();
  }

  Stream<int> installLanguage(ManifestLanguage language) {
    late final StreamController<int> controller;
    controller = StreamController<int>(
      onListen: () async {
        try {
          final downloadUrl = language.downloadUrl;
          if (downloadUrl == null) {
            throw StateError('Language ${language.id} has no download URL');
          }

          final directory = await getTemporaryDirectory();
          final tempFile = File(
            p.join(
              directory.path,
              'course-import-${DateTime.now().microsecondsSinceEpoch}.sqlite',
            ),
          );
          if (await tempFile.exists()) {
            await tempFile.delete();
          }

          try {
            await Dio().download(
              downloadUrl,
              tempFile.path,
              deleteOnError: true,
              onReceiveProgress: (received, total) {
                if (total > 0) {
                  controller.add((received / total * 100).round());
                }
              },
            );
            final actualSha256 = (await sha256.bind(tempFile.openRead()).first)
                .toString()
                .toLowerCase();
            final expectedSha256 = language.sha256.trim().toLowerCase();

            if (actualSha256 != expectedSha256) {
              throw StateError('SHA-256 mismatch for language ${language.id}');
            }

            await database.importCourseDatabase(
              tempFile,
              language.id,
              language.version,
            );
            supportedLanguages = await getSupportedLanguages();
            controller.add(100);
            await refreshCourse(notify: false);
            notifyListeners();
          } finally {
            if (await tempFile.exists()) {
              await tempFile.delete();
            }
          }
        } catch (error, stackTrace) {
          controller.addError(error, stackTrace);
        } finally {
          await controller.close();
        }
      },
    );

    return controller.stream;
  }

  Stream<int> uninstallLanguage(String language) {
    late final StreamController<int> controller;
    controller = StreamController<int>(
      onListen: () async {
        try {
          controller.add(0);
          await database.deleteLanguage(language);
          controller.add(100);

          supportedLanguages = await getSupportedLanguages();
          notifyListeners();
        } catch (error, stackTrace) {
          controller.addError(error, stackTrace);
        } finally {
          controller.close();
        }
      },
    );

    return controller.stream;
  }

  Future<List<ManifestLanguage>> checkForLanguageUpdates(
    Database database,
  ) async {
    if (currentManifest == null) return [];

    final languages = await database.select(database.supportedLanguages).get();

    final manifestLanguages = {
      for (final lang in currentManifest!.languages) lang.id: lang,
    };

    final updates = <ManifestLanguage>[];

    for (final language in languages) {
      final manifestLanguage = manifestLanguages[language.id];

      if (manifestLanguage != null) {
        final versionComparison = manifestLanguage.version.compareTo(
          language.version,
        );
        // We need to use .compareTo since the values are too big for ints

        if (versionComparison > 0) {
          updates.add(manifestLanguage);
        }
      }
    }
    return updates;
  }
}
