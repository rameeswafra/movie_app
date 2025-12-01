import 'package:flutter/material.dart';

class TVShowContainer extends StatefulWidget {
  final String title;
  final String imagePath;
  final String overView;

  const TVShowContainer({
    super.key,
    required this.title,
    required this.imagePath,
    required this.overView,
  });

  @override
  State<TVShowContainer> createState() => _TVShowContainerState();
}

class _TVShowContainerState extends State<TVShowContainer> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
      color: Colors.white10,
          border: Border.all(color: Colors.white10),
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
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 10),
              Text(widget.title, style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700)),
              SizedBox(height: 10),
              Text(widget.overView, style: TextStyle(fontSize: 15)),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
