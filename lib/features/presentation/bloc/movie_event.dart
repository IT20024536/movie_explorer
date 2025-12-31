import 'package:equatable/equatable.dart';

import '../../domain/entities/movie.dart';

abstract class MovieEvent extends Equatable {
  const MovieEvent();
  @override
  List<Object?> get props => [];
}

class LoadPopularMovies extends MovieEvent {}

class LoadMovieDetails extends MovieEvent {
  final int movieId;
  const LoadMovieDetails(this.movieId);

  @override
  List<Object?> get props => [movieId];
}

class SearchMovies extends MovieEvent {
  final String query;
  const SearchMovies(this.query);

  @override
  List<Object?> get props => [query];
}

class ToggleFavorite extends MovieEvent {
  final Movie movie;
  const ToggleFavorite(this.movie);

  @override
  List<Object?> get props => [movie];
}

