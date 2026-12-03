import '../models/show_model.dart';
import '../remote/show_remote_data_source.dart';

class ShowRepository {
  final ShowRemoteDataSource _remote = ShowRemoteDataSource();

  Future<List<ShowModel>> getShows({int page = 0}) =>
      _remote.fetchShows(page: page);

  Future<List<ShowModel>> searchShows(String q) => _remote.searchShows(q);
}
