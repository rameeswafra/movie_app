import 'package:flutter/material.dart';
import 'package:movie_app/pages/widget/movie_container.dart';

import '../models/movie_model.dart';
import '../services/movie_services.dart';

class NowPlayingPage extends StatefulWidget {
  const NowPlayingPage({super.key});

  @override
  State<NowPlayingPage> createState() => _NowPlayingPageState();
}

class _NowPlayingPageState extends State<NowPlayingPage> {
  List<MovieModel> nowPlayMovieList = [];

  //bool hasMore = true;
  bool isLoading = false;
  int currentPage = 1;
  int totalPage = 300;

  @override
  void initState() {
    fetchNowPlayingMovie();
    super.initState();
  }

  // Future<void> fetchNowPlayingMovie() async {
  //   //not to call the api call
  //   // isLoading false means we don't need to call again api
  //   // only call if  isLoading become true
  //   // same as we don't need to call api has no more list
  //   if (isLoading || !hasMore) {
  //     return;
  //   }
  //   setState(() {
  //     isLoading = true;
  //   });
  //
  //   try {
  //     final nowPlayMovies = await MovieServices().fetchMovies(
  //       page: currentPage,
  //     );
  //
  //     if (nowPlayMovies.isNotEmpty) {
  //       nowPlayMovieList.addAll(nowPlayMovies);
  //       currentPage++;
  //     } else {
  //       setState(() {
  //         hasMore = false;
  //       });
  //     }
  //     setState(() {
  //       isLoading = false;
  //     });
  //     print("wwwwwwwwwwwwwwwwwww${isLoading}");
  //   } catch (err) {
  //     print(err);
  //   }
  //   // } finally {
  //   //   setState(() {
  //   //     isLoading = false;
  //   //   });
  //   // }
  // }

  Future<void> fetchNowPlayingMovie() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<MovieModel> newNowPlayMovieList = await MovieServices()
          .fetchNowPlayingMovies(page: currentPage);
      if (newNowPlayMovieList.isNotEmpty) {
        setState(() {
          nowPlayMovieList = newNowPlayMovieList;
          // currentPage++;
        });
      } else {
        print("Now Movie list is empty");
      }
    } catch (er) {
      print("nowPlayMovieList $er");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void goToPreviousPage() {
    if (currentPage > 1) {
      setState(() {
        currentPage--;
      });
      fetchNowPlayingMovie();
    }
  }

  void goToNextPage() {
    if (currentPage < totalPage) {
      setState(() {
        currentPage++;
      });
      fetchNowPlayingMovie();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Now Playing")),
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
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: nowPlayMovieList.length,
                    itemBuilder: (context, index) {
                      return MovieContainer(
                        title: nowPlayMovieList[index].title ?? "",
                        imagePath: nowPlayMovieList[index].posterPath ?? "",
                        releaseDate: nowPlayMovieList[index].releaseDate ?? "",
                        overView: nowPlayMovieList[index].overview ?? "",
                        voteAverage: nowPlayMovieList[index].voteAverage ?? 0.0,
                        popularity: nowPlayMovieList[index].popularity ?? 0.0,
                      );
                    },
                  ),
                ),
                SizedBox(height: 2.5),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            goToPreviousPage();
                          });
                        },
                        child: Text("Previous"),
                      ),

                      Text("Page ${currentPage} of  page ${totalPage} "),

                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            goToNextPage();
                          });
                        },
                        child: Text("Next"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
      // ),
    );
  }
}
