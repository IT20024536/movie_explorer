import 'package:equatable/equatable.dart';
import '../../domain/entities/movie.dart';

abstract class MovieState extends Equatable {
  const MovieState();
  @override
  List<Object?> get props => [];
}

class MovieInitial extends MovieState {}

class MovieLoading extends MovieState {}

class PopularMoviesLoaded extends MovieState {
  final List<Movie> movies;
  const PopularMoviesLoaded(this.movies);

  @override
  List<Object?> get props => [movies];
}

class MovieDetailsLoaded extends MovieState {
  final Movie movie;
  const MovieDetailsLoaded(this.movie);

  @override
  List<Object?> get props => [movie];
}

class SearchMoviesLoaded extends MovieState {
  final List<Movie> movies;
  const SearchMoviesLoaded(this.movies);

  @override
  List<Object?> get props => [movies];
}

class MovieError extends MovieState {
  final String message;
  const MovieError(this.message);

  @override
  List<Object?> get props => [message];
}

class MovieWithFavoritesLoaded extends MovieState {
  final List<Movie> movies;
  final List<Movie> favorites;

  const MovieWithFavoritesLoaded({
    required this.movies,
    required this.favorites,
  });

  @override
  List<Object?> get props => [movies, favorites];
}
