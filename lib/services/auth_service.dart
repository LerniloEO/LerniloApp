import 'package:dio/dio.dart';
import 'package:dio_refresh/dio_refresh.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lernilo/models.dart';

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

class AuthService {
  final Dio _authDio;
  final TokenManager _tokenManager = TokenManager.instance;
  final _SecureRefreshStorage _refreshStorage;

  AuthService({required String baseUrl, Dio? authDio})
    : _authDio = authDio ?? Dio(BaseOptions(baseUrl: baseUrl)),
      _refreshStorage = _SecureRefreshStorage();

  bool get isLoggedIn => _tokenManager.refreshToken != null;

  TokenManager get tokenManager => _tokenManager;

  Future<void> loadRefreshToken() async {
    // Load refresh token from secure storage and fetches an access token.
    // If the refresh token is invalid, it is ignored.
    final refreshToken = await _refreshStorage.load();
    if (refreshToken == null) return;
    try {
      final accessToken = await refreshAccessToken(refreshToken);
      _tokenManager.setToken(
        TokenStore(accessToken: accessToken, refreshToken: refreshToken),
      );
      print("Used stored refresh token to login.");
    } catch (_) {
      print("Invalid refresh token loaded. Login required.");
    }
  }

  Future<String> refreshAccessToken(String refreshToken) async {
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

  Future<String?> getStoredRefreshToken() async {
    return _refreshStorage.load();
  }

  Future<TokenStore> handleRefresh() async {
    final storedRefresh = await _refreshStorage.load();

    if (storedRefresh == null) {
      return _emptyTokenStore;
    }

    try {
      final accessToken = await refreshAccessToken(storedRefresh);
      return TokenStore(accessToken: accessToken, refreshToken: storedRefresh);
    } on DioException catch (e) {
      if (e.response?.statusCode == 403) {
        return _emptyTokenStore;
      }
      rethrow;
    }
  }

  Future<({String accessToken, String refreshToken})> login(
    String username,
    String password,
  ) async {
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

    return (accessToken: accessToken, refreshToken: refreshToken);
  }

  Future<User> signup(
    String email,
    String name,
    String password,
    String lang,
  ) async {
    try {
      final response = await _authDio.post(
        "/login/signup",
        data: {
          "email": email,
          "name": name,
          "password": password,
          "lang": lang,
        },
      );
      return User.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        throw EmailAddressAlreadyExists();
      }
      if (e.response?.statusCode == 422) {
        final data = e.response!.data;
        if (data is Map<String, dynamic> &&
            data["status_code"] == 422 &&
            data["message"] is String) {
          throw InvalidEmailAddress();
        }
      }
      rethrow;
    }
  }

  Future<void> logout({bool callServer = true}) async {
    if (callServer) {
      try {
        await _authDio.post(
          "/login/logout",
          data: {"refresh_token": _tokenManager.refreshToken},
        );
      } catch (_) {}
    }

    await _refreshStorage.clear();
    _tokenManager.setToken(_emptyTokenStore);
  }

  Future<bool> testConnection() async {
    try {
      final response = await _authDio.get('/login/test');
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
