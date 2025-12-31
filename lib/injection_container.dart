import 'package:get_it/get_it.dart';
import 'core/network/dio_client.dart';
import 'features/data/datasources/movie_remote_datasource.dart';
import 'features/data/repositories/movie_repository_impl.dart';
import 'features/domain/repositories/movie_repository.dart';
import 'features/domain/usecases/get_movie_details.dart';
import 'features/domain/usecases/get_popular_movies.dart';
import 'features/domain/usecases/search_movies.dart';
import 'features/presentation/bloc/movie_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// Core
  sl.registerLazySingleton(() => DioClient());

  /// Data sources
  sl.registerLazySingleton<MovieRemoteDataSource>(
          () => MovieRemoteDataSourceImpl(sl()));

  /// Repository
  sl.registerLazySingleton<MovieRepository>(
          () => MovieRepositoryImpl(sl()));

  /// Use cases
  sl.registerLazySingleton(() => GetPopularMovies(sl()));
  sl.registerLazySingleton(() => GetMovieDetails(sl()));
  sl.registerLazySingleton(() => SearchMoviesUseCase(sl()));

  /// Bloc
  sl.registerFactory(() => MovieBloc(
    getPopularMovies: sl(),
    getMovieDetails: sl(),
    searchMoviesUseCase: sl(),
  ));
}
