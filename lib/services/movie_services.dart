import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../models/movie_model.dart';

class MovieServices {
  String _apiKey = dotenv.env["TMDB_KEY"] ?? "";

  String _bseUrl = "https://api.themoviedb.org/3/movie/upcoming";
  String baseURL = "https://api.themoviedb.org/3";
  String nowPlayingBaseUrl = "https://api.themoviedb.org/3/movie/now_playing";
  String searchMovieBaseUrl =
      "https://api.themoviedb.org/3/search/movie?query=Avengers&api_key=";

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
        print("==============${result}");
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

  Future<List<MovieModel>> SearchMovies({required String movieName}) async {
    try {
      final response = await http.get(
        Uri.parse("$baseURL/search/movie?query=$movieName&api_key=$_apiKey"),
      );
      final url = Uri.parse(
        "$baseURL/search/movie?query=$movieName&api_key=$_apiKey",
      );
      print("Request : $url");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> resultList = data["results"] ?? [];
        return resultList
            .map((searchMovie) => MovieModel.fromJson(searchMovie))
            .toList();
      } else {
        throw Exception("Error Searching movies");
      }
    } catch (error) {
      print("error fetching search movies $error");
      return [];
    }
  }

  ///similar movie

  Future<List<MovieModel>> getSimilarMovie({required int id}) async {
    try {
      final response = await http.get(
        Uri.parse("$baseURL/movie/$id/similar?api_key=$_apiKey"),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> result = data["results"];

        return result.map((movies) => MovieModel.fromJson(movies)).toList();
      } else {
        throw Exception("Error Similar movies");
      }
    } catch (er) {
      return [];
    }
  }

  //recomendad movie
  Future<List<MovieModel>> getRecomandedMovie({required int id}) async {
    try {
      final response = await http.get(
        Uri.parse("$baseURL/movie/$id/recommendations?api_key=$_apiKey"),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> result = data["results"];

        return result.map((movies) => MovieModel.fromJson(movies)).toList();
      } else {
        throw Exception("Error recommendations movies");
      }
    } catch (er) {
      return [];
    }
  }

  //movie image
  Future<List<MovieModel>> getMovieImage({required int id}) async {
    try {
      final response = await http.get(
        Uri.parse("$baseURL/movie/$id/images?api_key=$_apiKey"),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> result = data["backdrops"];

        return result.map((movies) => MovieModel.fromJson(movies)).toList();
      } else {
        throw Exception("Error images movies");
      }
    } catch (er) {
      return [];
    }
  }
}
