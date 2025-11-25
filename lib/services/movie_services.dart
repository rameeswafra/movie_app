import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../models/movie_model.dart';

class MovieServices {
  String _apiKey = dotenv.env["TMDB_KEY"] ?? "";

  String _bseUrl = "https://api.themoviedb.org/3/movie/upcoming";
  String nowPlayingBaseUrl = "https://api.themoviedb.org/3/movie/now_playing";

  Future<List<MovieModel>> fetchMovies({int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse("$_bseUrl?&api_key=$_apiKey&page=$page"),
      );
      final url = Uri.parse("$_bseUrl?&api_key=$_apiKey&page=$page");
      print("=================${url}");
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> result = data["results"];
        print("==============${result}");

        return result.map((movies) => MovieModel.fromJson(movies)).toList();
      } else {
        throw Exception("Failed to  load  the data ");
      }
    } catch (er) {
      print("============ $er");
      return [];
    }
  }

  ///fetch now playing movies

  Future<List<MovieModel>> fetchNowPlayingMovies({int page = 0}) async {
    try {
      final response = await http.get(
        Uri.parse("$nowPlayingBaseUrl?&api_key=$_apiKey&page=$page"),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> result = data["results"];
        return result
            .map((now_play_movie) => MovieModel.fromJson(now_play_movie))
            .toList();
      } else {
        throw Exception("Failed to load data of now playing list ");
      }
    } catch (er) {
      print("============ $er");
      return [];
    }
  }
}
