import 'package:dio/dio.dart';

/// The kinds of network problems the UI knows how to explain to the user.
enum ExceptionType {
  noInternet,
  timeout,
  unauthorized,
  server,
  emailInUse,
  tooManyRequests,
  unknown,
}

/// The only error type the rest of the app sees.
/// Repositories throw it, cubits catch it and show a friendly message.
class AppException implements Exception {
  const AppException(this.type, {this.message, this.statusCode});

  final ExceptionType type;

  /// Message sent by the server (if any). Useful for debugging.
  final String? message;

  final int? statusCode;

  /// Converts a Dio error into our own [AppException].
  factory AppException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const AppException(ExceptionType.timeout);

      case DioExceptionType.connectionError:
        return const AppException(ExceptionType.noInternet);

      case DioExceptionType.badResponse:
        final int? code = error.response?.statusCode;
        final String? serverMessage = _readServerMessage(error.response?.data);
        if (code == 401) {
          return AppException(
            ExceptionType.unauthorized,
            message: serverMessage,
            statusCode: code,
          );
        }
        return AppException(
          ExceptionType.server,
          message: serverMessage,
          statusCode: code,
        );

      default:
        return const AppException(ExceptionType.unknown);
    }
  }

  /// Reads {"message": "..."} from the response body if it exists.
  static String? _readServerMessage(dynamic data) {
    if (data is Map && data['message'] is String) {
      return data['message'] as String;
    }
    return null;
  }

  @override
  String toString() => 'AppException($type, $statusCode, $message)';
}
