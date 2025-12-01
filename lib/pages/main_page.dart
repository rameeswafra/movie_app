import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:movie_app/models/movie_model.dart';
import 'package:movie_app/pages/widget/movie_container.dart';
import 'package:movie_app/services/movie_services.dart';

import 'movie_details_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List<MovieModel> movieList = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;

  ///Fetching  movieDetails methode

  Future<void> _fetchMovies() async {
    if (_isLoading || !_hasMore) {
      return;
    }
    setState(() {
      _isLoading = true;
    });
    try {
      final newMovies = await MovieServices().fetchMovies(page: _currentPage);
      print("newMovies  length:${newMovies.length} ");
      if (_isLoading) {
        if (newMovies.isNotEmpty) {
          movieList.addAll(newMovies);
          _currentPage++;
        } else if (newMovies.isEmpty) {
          _hasMore = false;
        }
      }
    } catch (er) {
      print("Error :$er ");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    _fetchMovies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page", style: TextStyle(color: Colors.red)),
      ),
      body: NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification scrollNotification) {
          if (!_isLoading &&
              scrollNotification.metrics.pixels ==
                  scrollNotification.metrics.maxScrollExtent) {
            _fetchMovies();
          }
          return true;
        },
        child: ListView.builder(
          itemCount: movieList.length
               + (_isLoading ? 1 :0),
          itemBuilder: (context, index) {
            if(index ==  movieList.length ){
              return Center(
                child: SizedBox(
                  width: 40,
                  height: 30,
                  child: CircularProgressIndicator(
                    strokeWidth: 8.0, // optional: thinner or thicker
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                  ),
                ),
              );
            }
            return InkWell(
              onTap: (){ Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetailsPage(
                    movie: movieList[index], // Pass full movie model
                  ),
                ),
              );

              },
              child: MovieContainer(
               title: movieList[index].title ?? "",
                imagePath:  movieList[index].posterPath ?? "",
                releaseDate: movieList[index].releaseDate  ?? "",
                overView: movieList[index].overview ?? "",
                voteAverage: movieList[index].voteAverage ?? 0.0,
                popularity: movieList[index].popularity ?? 0.0,

              ),
            );
          },
        ),
      ),
    );
  }
}
