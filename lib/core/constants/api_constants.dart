/// Settings for talking to the backend.
class ApiConstants {
  ApiConstants._();

  /// While this is true, repositories return fake (mock) data.
  /// When the real backend is ready, set it to false.
  static const bool useMockData = true;

  /// PLACEHOLDER address, it is not a real server.
  /// Replace it when the backend is ready.
  static const String baseUrl = 'https://api.codezone.example/api';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 20);
}
