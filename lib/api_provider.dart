import 'package:dio/dio.dart';
import 'package:dio_refresh/dio_refresh.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/services/auth_service.dart';
import 'package:lernilo/services/vocab_service.dart';
import 'package:lernilo/shared_config.dart';

final TokenStore _emptyTokenStore = TokenStore(
  accessToken: null,
  refreshToken: null,
);

class APIProvider extends ChangeNotifier {
  User? user;
  bool isLoading = true;

  final Dio dio;
  final AuthService authService;
  final VocabService vocabService;

  APIProvider({
    Dio? dio,
    FlutterSecureStorage? secureStorage,
    BaseOptions? baseOptions,
    AuthService? authService,
    VocabService? vocabService,
  }) : dio = dio ?? Dio(baseOptions ?? BaseOptions(baseUrl: baseUrl)),
       authService =
           authService ??
           AuthService(secureStorage: secureStorage, baseOptions: baseOptions),
       vocabService =
           vocabService ??
           VocabService(
             // the dio instance will be replaced below
             dio: dio ?? Dio(baseOptions ?? BaseOptions(baseUrl: baseUrl)),
           ) {
    _initializeAuth();

    this.dio.interceptors.add(
      DioRefreshInterceptor(
        tokenManager: this.authService.tokenManager,
        authHeader: (tokenStore) {
          if (tokenStore.accessToken == null) {
            return {};
          }

          return {'Authorization': 'Bearer ${tokenStore.accessToken}'};
        },
        shouldRefresh: (response) =>
            response?.statusCode == 401 || response?.statusCode == 403,
        onRefresh: (dio, tokenStore) async {
          try {
            final newTokenStore = await this.authService.handleRefresh();
            if (newTokenStore.accessToken == null) {
              user = null;
              notifyListeners();
            }
            return newTokenStore;
          } catch (e) {
            user = null;
            notifyListeners();
            return _emptyTokenStore;
          }
        },
      ),
    );
    this.vocabService.setDio(this.dio);
  }

  Future<void> _initializeAuth() async {
    await authService.loadRefreshToken();
    isLoading = false;
    notifyListeners();
  }

  bool get isLoggedIn => authService.isLoggedIn;

  void _startLoading() {
    isLoading = true;
    notifyListeners();
  }

  void _stopLoading() {
    isLoading = false;
    notifyListeners();
  }

  Future<void> login(String username, String password) async {
    _startLoading();

    await authService.login(username, password);
    user = await _getUserData();
    _stopLoading();
  }

  Future<void> signup(String email, String name, String password) async {
    _startLoading();
    user = await authService.signup(email, name, password);
    _stopLoading();
  }

  Future<bool> testConnection() async {
    _startLoading();
    final data = authService.testConnection();
    _stopLoading();
    return data;
  }

  Future<User> _getUserData() async {
    final response = await dio.get("/me");
    final body = response.data;
    return User.fromJson(body);
  }

  Future<void> logout() async {
    _startLoading();
    await authService.logout();
    user = null;
    _stopLoading();
  }

  Future<({int count, List<VocabList> lists})> getVocabLists({
    int offset = 0,
    int limit = 100,
  }) async {
    return await vocabService.getVocabLists(offset: offset, limit: limit);
  }

  Future<VocabListDetail> getVocabListDetail(String listId) async {
    return await vocabService.getVocabListDetail(listId);
  }

  Future<VocabList> createVocabList(String name, String description) async {
    return await vocabService.createVocabList(name, description);
  }

  Future<void> updateVocabList(String listId, String name) async {
    return await vocabService.updateVocabList(listId, name);
  }

  Future<void> deleteVocabList(String listId) async {
    return await vocabService.deleteVocabList(listId);
  }

  Future<({int count, List<Vocab> vocabs})> getVocabs({
    int offset = 0,
    int limit = 100,
    String? listId,
  }) async {
    return await vocabService.getVocabs(
      offset: offset,
      limit: limit,
      listId: listId,
    );
  }

  Future<Vocab> getVocabDetail(String vocabId) async {
    return await vocabService.getVocabDetail(vocabId);
  }

  Future<Vocab> createVocab(
    String source,
    String translation,
    String listId,
  ) async {
    return await vocabService.createVocab(source, translation, listId);
  }

  Future<void> updateVocab(
    String vocabId,
    String? source,
    String? translation,
  ) async {
    return await vocabService.updateVocab(vocabId, source, translation);
  }

  Future<void> deleteVocab(String vocabId) async {
    return await vocabService.deleteVocab(vocabId);
  }

  /// Fetches all practice items for the given vocab list.
  Future<List<PracticeType>> getPractice(String vocabListId) async {
    return await vocabService.getPractice(vocabListId);
  }

  /// Submits an answer for a practice item and returns the rating.
  Future<(Rating, dynamic)> checkAnswer({
    required dynamic answer,
    required PracticeType practiceType,
  }) async {
    return await vocabService.checkAnswer(
      answer: answer,
      practiceType: practiceType,
    );
  }
}
