import 'package:flutter/material.dart';
import 'package:movie_app/models/movie_model.dart';
import 'package:movie_app/pages/widget/movie_container.dart';
import 'package:movie_app/services/movie_services.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  List<MovieModel> searchMovies = [];
  bool isLoading = false;

  Future<void> SearchMovies() async {
    setState(() {
      isLoading = true;
    });
    try {
      print("eeeeeeeeeeeeeeeeeeeeeeeeeee");
      print(_searchController.text);
      final movies = await MovieServices().SearchMovies(
        movieName: _searchController.text,
      );

      setState(() {
        searchMovies = movies;
      });
    } catch (er) {
      print("The fetch movies $er");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search Page")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: "Search Here",
                      labelText: "Search",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15.0)),
                      ),
                    ),

                    keyboardType: TextInputType.text,
                    onSubmitted: (_) => SearchMovies(),
                  ),
                ),
                SizedBox(width: 5.0),
                CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 20,
                  child: Icon(Icons.search, color: Colors.white, size: 30),
                ),
              ],
            ),
          ),
          if (isLoading == true)
            Center(
              child: SizedBox(
                width: 40,
                height: 30,
                child: CircularProgressIndicator(
                  strokeWidth: 8.0, // optional: thinner or thicker
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                ),
              ),
            )
          else if (searchMovies.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: searchMovies.length,
                itemBuilder: (context, index) {
                  return MovieContainer(
                    title: searchMovies[index].title ?? "",
                    imagePath: searchMovies[index].posterPath ?? "",
                    releaseDate: searchMovies[index].releaseDate ?? "",
                    overView: searchMovies[index].overview ?? "",
                    voteAverage: searchMovies[index].voteAverage ?? 0.0,
                    popularity: searchMovies[index].popularity ?? 0.0,
                  );
                },
              ),
            )
          else if (searchMovies.isEmpty)
            Center(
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
            ),
        ],
      ),
    );
  }
}
