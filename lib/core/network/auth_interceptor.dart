import 'package:dio/dio.dart';

import '../storage/local_storage.dart';

/// Runs on every request:
/// - adds the login token to the headers
/// - clears the token if the server says it is no longer valid (401)
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._storage);

  final LocalStorage _storage;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final String? token = _storage.authToken;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _storage.clearAuthToken();
    }
    handler.next(err);
  }
}
