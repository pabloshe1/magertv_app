import 'package:dio/dio.dart';

/// Pemetaan error jaringan ke pesan ramah bahasa Indonesia.
class DioExceptionMapper {
  static String toMessage(Object e) {
    if (e is DioException) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'Koneksi timeout. Coba lagi ya.';
        case DioExceptionType.connectionError:
          return 'Tidak ada koneksi internet.';
        case DioExceptionType.badResponse:
          final code = e.response?.statusCode;
          if (code == 429) {
            return 'Terlalu banyak permintaan. Tunggu sebentar lalu coba lagi.';
          }
          return 'Server bermasalah ($code). Coba lagi nanti.';
        default:
          return 'Gagal memuat data. Periksa koneksi internetmu.';
      }
    }
    return 'Terjadi kesalahan tak terduga.';
  }
}
