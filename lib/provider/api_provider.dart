import 'dart:async';

import 'package:dio/dio.dart';
import 'package:dio_refresh/dio_refresh.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/services/auth_service.dart';
import 'package:lernilo/services/practice_service.dart';
import 'package:lernilo/shared_config.dart';

final TokenStore _emptyTokenStore = TokenStore(
  accessToken: null,
  refreshToken: null,
);

class APIProvider extends ChangeNotifier {
  User? user;
  bool isLoading = true;

  List<Language> supportedLanguages = [];

  bool isPracticeRunning = false;
  PracticeQuestionMessage? currentPracticeQuestion;
  PracticeUnitDoneMessage? lastUnitDone;
  String? practiceError;

  final Dio dio;
  final AuthService authService;

  late final PracticeSocketClient practiceSocketClient;

  APIProvider({
    Dio? dio,
    FlutterSecureStorage? secureStorage,
    BaseOptions? baseOptions,
    AuthService? authService,
  }) : dio = dio ?? Dio(baseOptions ?? BaseOptions(baseUrl: baseUrl)),
       authService =
           authService ??
           AuthService(secureStorage: secureStorage, baseOptions: baseOptions) {
    _initializeAuth();

    // TODO: what happens when the access token is invalid?
    practiceSocketClient = PracticeSocketClient(
      baseUrl: Uri.parse(baseUrl).replace(scheme: "ws").toString(),
      accessTokenProvider: () async =>
          this.authService.tokenManager.accessToken,
    );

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
  }

  Future<void> _initializeAuth() async {
    await authService.loadRefreshToken();

    if (isLoggedIn) {
      user = await _getUserData();
    }
    await _startup();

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

  Future<List<Language>> getSupportedLanguages() async {
    final response = await dio.get("/course/languages");
    final body = response.data;
    return (body as List).map((e) => Language.fromJson(e)).toList();
  }

  Future<void> login(String username, String password) async {
    _startLoading();

    await authService.login(username, password);
    user = await _getUserData();
    _stopLoading();
  }

  Future<void> signup(
    String email,
    String name,
    String password,
    String lang,
  ) async {
    _startLoading();
    user = await authService.signup(email, name, password, lang);
    _stopLoading();
  }

  Future<void> _startup() async {
    supportedLanguages = await getSupportedLanguages();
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
  }

  Future<void> logout() async {
    _startLoading();
    await authService.logout();
    user = null;
    _stopLoading();
  }

  void resetPracticeState() {
    isPracticeRunning = false;
    currentPracticeQuestion = null;
    lastUnitDone = null;
    practiceError = null;
  }

  Future<void> startPracticeSession({
    required FutureOr<int> Function(PracticeQuestion question)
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
        onUnitDone: (message) {
          lastUnitDone = message;
          notifyListeners();
        },
        onFinished: () {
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
}
