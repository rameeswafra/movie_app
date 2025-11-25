class TvShowsModel {
  String? overview;
  String? posterPath;
  DateTime? firstAirDate;
  String? name;
  double? voteAverage;

  TvShowsModel({
    this.overview,
    this.posterPath,
    this.firstAirDate,
    this.name,
    this.voteAverage,
  });

  // convert to dart

  factory TvShowsModel.fromJson(Map<String, dynamic> json) => TvShowsModel(
    overview: json["overview"],
    posterPath: json["poster_path"],
    firstAirDate: json["first_air_date"] == null
        ? null
        : DateTime.parse(json["first_air_date"]),
    name: json["name"],
    voteAverage: json["vote_average"]?.toDouble(),
  );
}
