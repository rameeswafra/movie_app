import 'package:flutter/material.dart';
import 'package:movie_app/models/movie_model.dart';

class MovieDetailsPage extends StatelessWidget {
  final MovieModel movie;

  const MovieDetailsPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${movie.title}")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster
            if (movie.posterPath != null)
              Center(
                child: Image.network(
                  "https://image.tmdb.org/t/p/w500${movie.posterPath}",
                  height: 100,
                ),
              ),

            const SizedBox(height: 20),

            Text(
              "Title: ${movie.title}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              "Release Date: ${movie.releaseDate}",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Rating: ⭐ ${movie.voteAverage}",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Popularity: ${movie.popularity}",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text(
              "Overview:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              movie.overview ?? "No description available.",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
