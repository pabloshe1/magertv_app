import 'package:dio/dio.dart';

class DioClient {
  DioClient._();
  static final DioClient instance = DioClient._();

  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://api.tvmaze.com',
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 20),
    headers: {
      'User-Agent': 'MagerTV/1.0 (capstone-sanbercode)',
      'Accept': 'application/json',
    },
  ));

  /// GET dengan retry otomatis saat kena rate limit HTTP 429.
  Future<Response<T>> get<T>(String path,
      {Map<String, dynamic>? query, int maxRetry = 2}) async {
    for (int attempt = 1;; attempt++) {
      try {
        return await _dio.get<T>(path, queryParameters: query);
      } on DioException catch (e) {
        if (e.response?.statusCode == 429 && attempt < maxRetry) {
          await Future.delayed(Duration(seconds: 3 * attempt));
          continue;
        }
        rethrow;
      }
    }
  }
}
