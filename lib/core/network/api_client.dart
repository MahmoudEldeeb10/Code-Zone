import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/api_constants.dart';
import '../storage/local_storage.dart';
import 'app_exception.dart';
import 'auth_interceptor.dart';

/// The single place where HTTP requests are sent.
/// Repositories use this class and never create Dio themselves.
///
/// Every method returns the decoded JSON (Map or List)
/// and throws [AppException] when something goes wrong.
class ApiClient {
  ApiClient(LocalStorage storage)
    : _dio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: ApiConstants.connectTimeout,
          receiveTimeout: ApiConstants.receiveTimeout,
          headers: {'Accept': 'application/json'},
        ),
      ) {
    _dio.interceptors.add(AuthInterceptor(storage));

    // Print requests and responses in the console, debug mode only.
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: false, // Do not print the token.
        ),
      );
    }
  }

  final Dio _dio;

  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) {
    return _send(() => _dio.get(path, queryParameters: queryParameters));
  }

  Future<dynamic> post(String path, {Object? data}) {
    return _send(() => _dio.post(path, data: data));
  }

  Future<dynamic> put(String path, {Object? data}) {
    return _send(() => _dio.put(path, data: data));
  }

  Future<dynamic> delete(String path, {Object? data}) {
    return _send(() => _dio.delete(path, data: data));
  }

  /// Runs a request and converts any Dio error to [AppException].
  Future<dynamic> _send(Future<Response<dynamic>> Function() request) async {
    try {
      final Response<dynamic> response = await request();
      return response.data;
    } on DioException catch (error) {
      throw AppException.fromDioException(error);
    }
  }
}
