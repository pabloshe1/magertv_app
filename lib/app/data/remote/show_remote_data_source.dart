import '../../core/network/dio_client.dart';
import '../models/show_model.dart';

class ShowRemoteDataSource {
  final DioClient _client = DioClient.instance;

  /// GET /shows?page=n -> array Show langsung.
  Future<List<ShowModel>> fetchShows({int page = 0}) async {
    final res =
        await _client.get<List<dynamic>>('/shows', query: {'page': page});
    return (res.data ?? [])
        .whereType<Map<String, dynamic>>()
        .map(ShowModel.fromJson)
        .toList();
  }

  /// GET /search/shows?q=x -> array {score, show}, ambil field .show.
  Future<List<ShowModel>> searchShows(String q) async {
    final res =
        await _client.get<List<dynamic>>('/search/shows', query: {'q': q});
    return (res.data ?? [])
        .whereType<Map<String, dynamic>>()
        .map((e) => e['show'])
        .whereType<Map<String, dynamic>>()
        .map(ShowModel.fromJson)
        .toList();
  }
}
