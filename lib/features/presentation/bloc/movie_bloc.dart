import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/movie.dart';
import 'movie_event.dart';
import 'movie_state.dart';
import '../../domain/usecases/get_popular_movies.dart';
import '../../domain/usecases/get_movie_details.dart';
import '../../domain/usecases/search_movies.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final GetPopularMovies getPopularMovies;
  final GetMovieDetails getMovieDetails;
  final SearchMoviesUseCase searchMoviesUseCase;

  final List<Movie> _favorites = [];
  List<Movie> _currentMovies = [];

  MovieBloc({
    required this.getPopularMovies,
    required this.getMovieDetails,
    required this.searchMoviesUseCase,
  }) : super(MovieInitial()) {

    on<LoadPopularMovies>((event, emit) async {
      emit(MovieLoading());
      try {
        final movies = await getPopularMovies();

        for (var movie in movies) {
          movie.isFavorite = _favorites.any((fav) => fav.id == movie.id);
        }

        _currentMovies = movies;

        emit(MovieWithFavoritesLoaded(
          movies: _currentMovies,
          favorites: _favorites,
        ));
      } catch (e) {
        emit(MovieError("Failed to load popular movies"));
      }
    });


    on<LoadMovieDetails>((event, emit) async {
      emit(MovieLoading());
      try {
        final movie = await getMovieDetails(event.movieId);
        emit(MovieDetailsLoaded(movie));
      } catch (e) {
        emit(MovieError("Failed to load movie details"));
      }
    });

    on<SearchMovies>((event, emit) async {
      emit(MovieLoading());
      try {
        final searchResults = await searchMoviesUseCase(event.query);
        _currentMovies = searchResults;
        emit(MovieWithFavoritesLoaded(
          movies: _currentMovies,
          favorites: _favorites,
        ));
      } catch (e) {
        emit(MovieError("Failed to search movies"));
      }
    });

    on<ToggleFavorite>((event, emit) {
      final exists = _favorites.any((m) => m.id == event.movie.id);

      if (exists) {
        _favorites.removeWhere((m) => m.id == event.movie.id);
      } else {
        _favorites.add(event.movie);
      }

      _currentMovies = _currentMovies.map((movie) {
        if (movie.id == event.movie.id) {
          return Movie(
            id: movie.id,
            title: movie.title,
            posterPath: movie.posterPath,
            voteAverage: movie.voteAverage,
            releaseDate: movie.releaseDate,
            overview: movie.overview,
            isFavorite: !exists, // toggle state
          );
        }
        return movie;
      }).toList();

      emit(MovieWithFavoritesLoaded(
        movies: _currentMovies,
        favorites: _favorites,
      ));
    });

  }

  List<Movie> get favorites => _favorites;
}
