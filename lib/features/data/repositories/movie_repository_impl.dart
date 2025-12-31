import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_remote_datasource.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remote;

  MovieRepositoryImpl(this.remote);

  @override
  Future<List<Movie>> getPopularMovies({int page = 1}) {
    return remote.getPopularMovies(page: page);
  }

  @override
  Future<List<Movie>> searchMovies(String query, {int page = 1}) {
    return remote.searchMovies(query, page: page);
  }

  @override
  Future<Movie> getMovieDetails(int id) {
    return remote.getMovieDetails(id);
  }
}
