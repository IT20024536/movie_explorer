import 'package:flutter/material.dart';
import '../../../core/constants/app_contants.dart';
import '../../data/models/movie_model.dart';

class MovieCard extends StatelessWidget {
  final MovieModel movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(
          "${AppConstants.imageBaseUrl}${movie.posterPath}",
          width: 50,
        ),
        title: Text(movie.title),
        subtitle: Text("⭐ ${movie.rating}"),
      ),
    );
  }
}
