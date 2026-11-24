import 'dart:async';

import 'package:dio/dio.dart';
import 'package:dio_refresh/dio_refresh.dart';
import 'package:flutter/widgets.dart';

import '../models/course.dart';
import '../models/practice.dart';
import '../models/user.dart';
import '../services/auth_service.dart';
import '../services/practice_service.dart';

final TokenStore _emptyTokenStore = TokenStore(
  accessToken: null,
  refreshToken: null,
);

class APIProvider extends ChangeNotifier {
  User? user;
  bool isLoading = true;

  List<Language> supportedLanguages = [];
  Course? course;

  bool isPracticeRunning = false;
  PracticeQuestionMessage? currentPracticeQuestion;
  PracticeFinishMessage? finishMessage;
  String? practiceError;

  List<String> likedSentences = [];

  final Dio dio;
  final AuthService authService;

  late final PracticeSocketClient practiceSocketClient;

  final String baseUrl;

  APIProvider({required String baseUrl})
    : dio = Dio(BaseOptions(baseUrl: baseUrl)),
      authService = AuthService(baseUrl: baseUrl),
      baseUrl = baseUrl {
    _initializeAuth();

    practiceSocketClient = PracticeSocketClient(
      baseUrl: Uri.parse(baseUrl).replace(scheme: "ws").toString(),
      accessTokenProvider: () async => authService.tokenManager.accessToken,
      onRejected: () async {
        authService.tokenManager.setToken(await _refreshToken());
      },
    );

    dio.interceptors.add(
      DioRefreshInterceptor(
        tokenManager: authService.tokenManager,
        authHeader: (tokenStore) {
          if (tokenStore.accessToken == null) {
            return {};
          }

          return {'Authorization': 'Bearer ${tokenStore.accessToken}'};
        },
        shouldRefresh: (response) =>
            response?.statusCode == 401 || response?.statusCode == 403,
        onRefresh: (dio, tokenStore) => _refreshToken(),
      ),
    );
  }

  Future<TokenStore> _refreshToken() async {
    try {
      final newTokenStore = await authService.handleRefresh();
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
  }

  Future<void> _initializeAuth() async {
    await authService.loadRefreshToken();

    await _startup();
    if (isLoggedIn) {
      user = await _getUserData();
      await _startupLogin();
    }

    _stopLoading();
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

  Future<List<Language>> getSupportedLanguages() async {
    final response = await dio.get("/course/languages");
    final body = response.data;
    return (body as List).map((e) => Language.fromJson(e)).toList();
  }

  String getLanguageName(String langCode) {
    final lang = supportedLanguages
        .where((lang) => lang.id == langCode)
        .firstOrNull;

    return lang == null ? "[$langCode]" : lang.name;
  }

  Future<List<Sentence>> getSentenceInformation(List<String> ids) async {
    final response = await dio.get(
      "/course/sentences",
      queryParameters: {"ids": ids},
    );
    final body = response.data;
    return (body as List).map((e) => Sentence.fromJson(e)).toList();
  }

  Future<Course> getCourse() async {
    final response = await dio.get("/course/structure");
    final body = response.data;
    return Course.fromJson(body);
  }

  Future<void> login(String email, String password) async {
    _startLoading();

    try {
      await authService.login(email, password);
      user = await _getUserData();
      await _startupLogin();
    } finally {
      _stopLoading();
    }
  }

  Future<void> signup(
    String email,
    String name,
    String password,
    String lang,
  ) async {
    _startLoading();
    try {
      user = await authService.signup(email, name, password, lang);
      await login(email, password);
    } finally {
      _stopLoading();
    }
  }

  Future<void> _startup() async {
    supportedLanguages = await getSupportedLanguages();
  }

  Future<void> _startupLogin() async {
    await refreshCourse(notify: false);
    await refreshLikedSentences(notify: false);
  }

  Future<void> refreshCourse({bool notify = true}) async {
    course = await getCourse();
    if (notify) {
      notifyListeners();
    }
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

  Future<void> updateUser({String? name, String? email, String? lang}) async {
    final response = await dio.patch(
      "/me",
      data: {"name": ?name, "email": ?email, "lang": ?lang},
    );
    final body = response.data;
    user = User.fromJson(body);
    notifyListeners();
  }

  Future<void> changePassword({
    required String current,
    required String newPassword,
  }) async {
    await dio.post(
      "/login/change-password",
      data: {"current_password": current, "new_password": newPassword},
    );
  }

  Future<void> deleteAccount() async {
    await dio.delete("/me");
    logout(callServer: false);
  }

  Future<void> logout({bool callServer = true}) async {
    _startLoading();
    await authService.logout(callServer: callServer);
    user = null;
    _stopLoading();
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
      await practiceSocketClient.run(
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
    final response = await dio.get("/liked-sentences");
    final body = response.data;

    return List<String>.from(body as List);
  }

  Future<void> refreshLikedSentences({bool notify = true}) async {
    likedSentences = await getLikedSentences();

    if (notify) {
      notifyListeners();
    }
  }

  Future<void> addLikedSentence(String sentenceId) async {
    await dio.post(
      "/liked-sentences",
      queryParameters: {"sentence_id": sentenceId},
    );
  }

  Future<void> deleteLikedSentence(String sentenceId) async {
    await dio.delete(
      "/liked-sentences",
      queryParameters: {"sentence_id": sentenceId},
    );
  }
}
