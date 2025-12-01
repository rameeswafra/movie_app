import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../models/tv_shows.dart';

class TVSeriesService {
  final apiKey = dotenv.env["TMDB_KEY"];
  String _apiKey = dotenv.env["TMDB_KEY"] ?? "";
  final baseEndpoint = "https://api.themoviedb.org/3/tv";

  // https://api.themoviedb.org/3/tv/top_rated?api_key=
  // https://api.themoviedb.org/3/tv/airing_today?api_key=
  // https://api.themoviedb.org/3/tv/popular?api_key=

  Future <List<TvShowsModel>> fetchTVSeries() async {
    try {
      final topRelatedResponse = await http.get(
        Uri.parse("$baseEndpoint/top_rated?api_key=$apiKey"),
      );
      final airingTodayResponse = await http.get(
        Uri.parse("$baseEndpoint/airing_today?api_key=$apiKey"),
      );
      final popularResponse = await http.get(
        Uri.parse("$baseEndpoint/popular?api_key=$apiKey"),
      );

      if (topRelatedResponse.statusCode == 200 &&
          airingTodayResponse.statusCode == 200 &&
          popularResponse.statusCode == 200) {
        final topRelatedResponseData = json.decode(topRelatedResponse.body);
        final airingTodayResponseData = json.decode(topRelatedResponse.body);
        final popularResponseData = json.decode(topRelatedResponse.body);

        final List<dynamic> topRelatedResponseDataResult =
            topRelatedResponseData["results"] ?? [];
        final List<dynamic> airingTodayResponseDataResult =
            airingTodayResponseData["results"] ?? [];
        final List<dynamic> popularResponseDataResult =
            popularResponseData["results"] ?? [];

        List<TvShowsModel> tvShows = [];

        tvShows.addAll(
          topRelatedResponseDataResult
              .map((e) => TvShowsModel.fromJson(e))
              .take(10),
        );
        tvShows.addAll(
          airingTodayResponseDataResult
              .map((e) => TvShowsModel.fromJson(e))
              .take(10),
        );
        tvShows.addAll(
          popularResponseDataResult
              .map((e) => TvShowsModel.fromJson(e))
              .take(10),
        );

        return tvShows;
      } else {
        throw Exception("Fail to getting TV Shows ");
      }
    } catch (error) {
      print(error);
      return [];
    }
  }
}
