import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../models/movie_model.dart';

class MovieServices {
  String _apiKey = dotenv.env["TMDB_KEY"] ?? "";

  String _bseUrl = "https://api.themoviedb.org/3/movie/upcoming";

  Future<List<MovieModel>> fetchMovies({int page = 1}) async {
    try {
      final response = await http.get(Uri.parse("$_bseUrl?&api_key=$_apiKey&page=$page"));
      final url =Uri.parse("$_bseUrl?&api_key=$_apiKey&page=$page");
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
}
