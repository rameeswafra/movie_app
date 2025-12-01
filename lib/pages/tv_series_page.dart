import 'package:flutter/material.dart';
import 'package:movie_app/models/tv_shows.dart';
import 'package:movie_app/pages/widget/tv_show_container.dart';

import '../services/tv_series_service.dart';

class TvSeriesPage extends StatefulWidget {
  const TvSeriesPage({super.key});

  @override
  State<TvSeriesPage> createState() => _TvSeriesPageState();
}

class _TvSeriesPageState extends State<TvSeriesPage> {
  bool isLoading = true;
  List<TvShowsModel> tvShowsList = [];

  @override
  void initState() {
    fetchTVSeries();
    super.initState();
  }

  Future<void> fetchTVSeries() async {


    try {
      final tvSeries = await TVSeriesService().fetchTVSeries();
      tvShowsList = tvSeries;
      setState(() {
        isLoading = false;
      });

    } catch (er) {
      print(er);
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TV Series Page")),
      body: isLoading
          ? Center(
              child: SizedBox(
                width: 40,
                height: 30,
                child: CircularProgressIndicator(
                  strokeWidth: 8.0, // optional: thinner or thicker
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                ),
              ),
            )
          : tvShowsList.isNotEmpty
          ? ListView.builder(
              itemCount: tvShowsList.length,
              itemBuilder: (context, index) {
                return TVShowContainer(
                  title: tvShowsList[index].name ?? "",
                  imagePath: tvShowsList[index].posterPath ?? "",

                  overView: tvShowsList[index].overview ?? "",
                );
              },
            )
          : tvShowsList.isEmpty ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.movie_filter_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    "No Movies Found",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : SizedBox.shrink(),
    );
  }
}
