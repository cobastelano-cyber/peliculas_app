import 'package:flutter/material.dart';
import 'package:peliculas_app/provider/movies_provider.dart';
import 'package:peliculas_app/widgets/card_swiper_widget.dart';
import 'package:peliculas_app/widgets/movie_slider_widget.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Peliculas en Cartelera'),
        actions: [
          IconButton(icon: Icon(Icons.search_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CardSwiperWidget(movies: moviesProvider.onDisplayMovies),
            MovieSliderWidget(),
          ],
        ),
      ),
    );
  }
}
