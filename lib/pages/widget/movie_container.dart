import 'package:flutter/material.dart';

class MovieContainer extends StatefulWidget {
  final String title;
  final String imagePath;
  final String releaseDate;
  final String overView;
  final double voteAverage;
  final double popularity;

  const MovieContainer({
    super.key,
    required this.title,
    required this.imagePath,
    required this.releaseDate,
    required this.overView,
    required this.voteAverage,
    required this.popularity,
  });

  @override
  State<MovieContainer> createState() => _MovieContainerState();
}

class _MovieContainerState extends State<MovieContainer> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blueGrey.shade900),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  "https://image.tmdb.org/t/p/w500${widget.imagePath}",
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),


              Text(widget.title, style: TextStyle(fontSize: 25)),
              SizedBox(height: 10),
              Text(
                " Release Date : ${widget.releaseDate}",
                style: TextStyle(fontSize: 14, color: Colors.red),
              ),
              SizedBox(height: 10),
              Text(
                "Over view",
                style: TextStyle(fontSize: 16, color: Colors.red),
              ),
              SizedBox(height: 10),
              Text(widget.overView, style: TextStyle(fontSize: 15)),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Vote Average : ${widget.voteAverage.toString()}",
                    style: TextStyle(fontSize: 15),
                  ),
                  Text(
                    "Vote Average : ${widget.popularity.toString()}",
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
              SizedBox(height: 10),
              ],
          ),
        ),
      ),
    );
  }
}
