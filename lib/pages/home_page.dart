import 'package:flutter/material.dart';
import 'package:movie_app/pages/main_page.dart';
import 'package:movie_app/pages/search_page.dart';
import 'package:movie_app/pages/tv_series_page.dart';

import 'now_playing_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final  _pages = [
    MainPage(),
    NowPlayingPage(),
    TvSeriesPage(),
    SearchPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_fill),
            label: "Now PlaY",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie_creation),
            label: "TV Series",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
        ],
        unselectedItemColor: Colors.white,
        selectedItemColor: Colors.red,
        selectedFontSize: 12,
        mouseCursor: SystemMouseCursors.click,
      ),
      body: _pages[_selectedIndex],
    );
  }
}
