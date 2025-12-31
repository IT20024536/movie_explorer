import '../../domain/entities/movie.dart';
import '../../../core/network/dio_client.dart';

abstract class MovieRemoteDataSource {
  Future<List<Movie>> getPopularMovies({int page = 1});
  Future<List<Movie>> searchMovies(String query, {int page = 1});
  Future<Movie> getMovieDetails(int id);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final DioClient dioClient;

  MovieRemoteDataSourceImpl(this.dioClient);

  static const String baseUrl = "https://api.themoviedb.org/3";
  static const String apiKey = "ca91d2ea10213ecd03e36804609fac42";

  @override
  Future<List<Movie>> getPopularMovies({int page = 1}) async {
    final response = await dioClient.get("$baseUrl/movie/popular", queryParameters: {
      "api_key": apiKey,
      "page": page,
    });

    final results = response.data["results"] as List;
    return results.map((json) => Movie.fromJson(json)).toList();
  }

  @override
  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    final response = await dioClient.get("$baseUrl/search/movie", queryParameters: {
      "api_key": apiKey,
      "query": query,
      "page": page,
    });

    final results = response.data["results"] as List;
    return results.map((json) => Movie.fromJson(json)).toList();
  }

  @override
  Future<Movie> getMovieDetails(int id) async {
    final response = await dioClient.get("$baseUrl/movie/$id", queryParameters: {
      "api_key": apiKey,
    });

    return Movie.fromJson(response.data);
  }
}
