import 'package:dio/dio.dart';
import 'package:lernilo/models.dart';

class VocabService {
  late Dio _dio;

  VocabService({required Dio dio}) : _dio = dio;

  void setDio(Dio dio) {
    _dio = dio;
  }

  Future<({int count, List<VocabList> lists})> getVocabLists({
    int offset = 0,
    int limit = 100,
  }) async {
    print("Fetching list...");
    final response = await _dio.get(
      "/lists",
      queryParameters: {'offset': offset, 'limit': limit},
    );
    print("Fetched list");
    final body = response.data;
    print(body);
    final listsJson = body['lists'] as List<dynamic>;
    return (
      lists: listsJson
          .map((e) => VocabList.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: body['count'] as int,
    );
  }

  Future<VocabListDetail> getVocabListDetail(String listId) async {
    final response = await _dio.get("/lists/$listId");
    final body = response.data;
    return VocabListDetail.fromJson(body);
  }

  Future<VocabList> createVocabList(String name, String description) async {
    final response = await _dio.post(
      "/lists",
      data: {'name': name, 'description': description},
    );
    final body = response.data;
    return VocabList.fromJson(body);
  }

  Future<void> updateVocabList(String listId, String name) async {
    await _dio.patch("/lists/$listId", data: {'name': name});
  }

  Future<void> deleteVocabList(String listId) async {
    await _dio.delete("/lists/$listId");
  }

  Future<({int count, List<Vocab> vocabs})> getVocabs({
    int offset = 0,
    int limit = 100,
    String? listId,
  }) async {
    Map<String, dynamic> parameters = {'offset': offset, 'limit': limit};
    if (listId != null) {
      parameters['list_id'] = listId;
    }
    final response = await _dio.get("/vocabs", queryParameters: parameters);
    final body = response.data;
    final vocabsJson = body['vocabularies'] as List<dynamic>;
    return (
      vocabs: vocabsJson
          .map((e) => Vocab.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: body['count'] as int,
    );
  }

  Future<Vocab> getVocabDetail(String vocabId) async {
    final response = await _dio.get("/vocabs/$vocabId");
    final body = response.data;
    return Vocab.fromJson(body);
  }

  Future<Vocab> createVocab(
    String source,
    String translation,
    String listId,
  ) async {
    final data = {
      'source': source,
      'translation': translation,
      'list_id': listId,
    };
    final response = await _dio.post("/vocabs", data: data);
    final body = response.data;
    return Vocab.fromJson(body);
  }

  Future<void> updateVocab(
    String vocabId,
    String? source,
    String? translation,
  ) async {
    final data = <String, String>{};
    if (source != null) {
      data['source'] = source;
    }
    if (translation != null) {
      data['translation'] = translation;
    }
    await _dio.patch("/vocabs/$vocabId", data: data);
  }

  Future<void> deleteVocab(String vocabId) async {
    await _dio.delete("/vocabs/$vocabId");
  }

  /// Fetches all practice items for the given vocab list.
  /// Returns a list of [PracticeType] which can be any supported practice type.
  Future<List<PracticeType>> getPractice(String vocabListId) async {
    final response = await _dio.get(
      "/practice",
      queryParameters: {'vocab_list_id': vocabListId},
    );
    final body = response.data as List<dynamic>;
    return body
        .map((e) => PracticeType.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Submits an answer for a practice item and returns the rating and the correct answer
  Future<(Rating, dynamic)> checkAnswer({
    required dynamic answer,
    required PracticeType practiceType,
  }) async {
    print(practiceType.toJson());
    final response = await _dio.post(
      "/practice/check",
      data: {'answer': answer, 'practice_type': practiceType.toJson()},
    );
    return (Rating.fromInt(response.data[0] as int), response.data[1]);
  }
}
