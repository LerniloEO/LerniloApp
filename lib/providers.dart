import 'package:dio/dio.dart';
import 'package:dio_refresh/dio_refresh.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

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
}

const String _baseUrl = 'http://192.168.178.26:9000/';
final TokenStore _emptyTokenStore = TokenStore(
  accessToken: null,
  refreshToken: null,
);

class _SecureRefreshStorage {
  static const _key = 'refresh_token';
  final FlutterSecureStorage _storage;

  const _SecureRefreshStorage([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  Future<void> save(String refreshToken) =>
      _storage.write(key: _key, value: refreshToken);

  Future<String?> load() => _storage.read(key: _key);

  Future<void> clear() => _storage.delete(key: _key);
}

class APIProvider extends ChangeNotifier {
  User? user;

  final Dio dio;
  final Dio _authDio;
  final TokenManager _tokenManager = TokenManager.instance;

  final _SecureRefreshStorage _refreshStorage;

  APIProvider({
    Dio? dio,
    FlutterSecureStorage? secureStorage,
    BaseOptions? baseOptions,
  }) : dio = dio ?? Dio(baseOptions ?? BaseOptions(baseUrl: _baseUrl)),
       _authDio = Dio(baseOptions ?? BaseOptions(baseUrl: _baseUrl)),
       _refreshStorage = _SecureRefreshStorage(secureStorage) {
    loadRefreshToken();

    this.dio.interceptors.add(
      DioRefreshInterceptor(
        tokenManager: _tokenManager,
        authHeader: (tokenStore) {
          if (tokenStore.accessToken == null) {
            return {};
          }

          return {'Authorization': 'Bearer ${tokenStore.accessToken}'};
        },
        shouldRefresh: (response) =>
            response?.statusCode == 401 || response?.statusCode == 403,
        onRefresh: (dio, tokenStore) async {
          final storedRefresh = await _refreshStorage.load();

          if (storedRefresh == null) {
            user = null;
            notifyListeners();
            return _emptyTokenStore;
          }

          try {
            final accessToken = await _refreshAccessToken(storedRefresh);
            return TokenStore(
              accessToken: accessToken,
              refreshToken: storedRefresh,
            );
          } on DioException catch (e) {
            if (e.response?.statusCode == 403) {
              user = null;
              notifyListeners();
              return _emptyTokenStore;
            }
            rethrow;
          }
        },
      ),
    );
    _authDio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }

  Future<void> loadRefreshToken() async {
    final refreshToken = await _refreshStorage.load();
    if (refreshToken == null) return;
    try {
      final accessToken = await _refreshAccessToken(refreshToken);
      _tokenManager.setToken(
        TokenStore(accessToken: accessToken, refreshToken: refreshToken),
      );
    } catch (_) {
      print("invalid refresh token loaded");
    }
  }

  Future<String> _refreshAccessToken(String refreshToken) async {
    final response = await _authDio.post(
      "/login/refresh",
      data: {"refresh_token": refreshToken},
      options: Options(contentType: Headers.jsonContentType),
    );

    final body = response.data;
    if (body is String) return body;

    throw DioException(
      requestOptions: response.requestOptions,
      response: response,
      error: "Unexpected refresh response shape",
      type: DioExceptionType.badResponse,
    );
  }

  bool get isLoggedIn => _tokenManager.refreshToken != null;

  Future<void> login(String username, String password) async {
    final response = await _authDio.post(
      "/login/login",
      data: {"username": username, "password": password},
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );
    final data = response.data;
    if (data is! Map) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: "Unexpected login response shape",
        type: DioExceptionType.badResponse,
      );
    }
    final accessToken = data["access_token"]?.toString();
    final refreshToken = data["refresh_token"]?.toString();
    if (accessToken == null || refreshToken == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: "Missing tokens in login response",
        type: DioExceptionType.badResponse,
      );
    }
    await _refreshStorage.save(refreshToken);
    final store = TokenStore(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
    _tokenManager.setToken(store);

    user = await getUserData();
    notifyListeners();
  }

  Future<void> signup(String email, String name, String password) async {
    try {
      print("Signing up user...");
      final response = await _authDio.post(
        "/login/signup",
        data: {"email": email, "name": name, "password": password},
      );
      user = User.fromJson(response.data);
      notifyListeners();
      print("Signup successful.");
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        throw EmailAddressAlreadyExists();
      }
      rethrow;
    }
  }

  Future<bool> testConnection() async {
    try {
      final response = await dio.get('/login/test');
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Future<User> getUserData() async {
    final response = await dio.get("/me");
    final body = response.data;
    return User.fromJson(body);
  }

  Future<void> logout() async {
    await _refreshStorage.clear();
    _tokenManager.setToken(_emptyTokenStore);

    user = null;
    notifyListeners();
  }
}
