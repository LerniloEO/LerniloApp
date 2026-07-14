import 'package:dio/dio.dart';
import 'package:dio_refresh/dio_refresh.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/services/auth_service.dart';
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
}
