import '../../core/network/dio_exception.dart';
import '../../core/network/result.dart';
import '../models/show_model.dart';
import '../remote/show_remote_data_source.dart';

class ShowRepository {
  final ShowRemoteDataSource _remote = ShowRemoteDataSource();

  Future<Result<List<ShowModel>>> getShows({int page = 0}) async {
    try {
      return Success(await _remote.fetchShows(page: page));
    } catch (e) {
      return Failure(DioExceptionMapper.toMessage(e));
    }
  }

  Future<Result<List<ShowModel>>> searchShows(String q) async {
    try {
      return Success(await _remote.searchShows(q));
    } catch (e) {
      return Failure(DioExceptionMapper.toMessage(e));
    }
  }
}
