import 'package:dio/dio.dart';

/// Thin wrapper around Dio that every feature's data layer can depend on.
///
/// Today the app runs entirely on mock repositories (see each feature's
/// `data/` folder) so the UI and state management can be built and reviewed
/// independently of backend availability. Once the real API (Section 3.2 of
/// the implementation proposal) is live, swap the mock repositories for
/// implementations that call through [ApiClient] instead.
class ApiClient {
  ApiClient({String? baseUrl})
      : dio = Dio(
          BaseOptions(
            baseUrl: baseUrl ?? const String.fromEnvironment(
              'API_BASE_URL',
              defaultValue: 'https://api.peakform.example.com/v1',
            ),
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // TODO: attach auth bearer token from secure storage here.
          handler.next(options);
        },
        onError: (error, handler) {
          // TODO: centralize auth-refresh / retry logic here.
          handler.next(error);
        },
      ),
    );
  }

  final Dio dio;
}
