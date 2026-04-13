import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:peliculas_app/models/movie.dart';

class CardSwiperWidget extends StatelessWidget {
  final List<Movie> movies;

  const CardSwiperWidget({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    //Calcula el tamaño de la pantalla
    final size = MediaQuery.of(context).size;
    //verificar si existen peliculas
    if (this.movies.length == 0) {
      return Container(
        width: double.infinity,
        height: size.height * 0.5,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return SizedBox(
      width: double.infinity,
      height: size.height * 0.5,
      child: Swiper(
        layout: SwiperLayout.STACK,
        itemCount: 10,
        itemWidth: size.width * 0.6,
        itemHeight: size.height * 0.4,
        //Construye los elementos del swiper
        itemBuilder: (BuildContext context, int index) {
          final movie = movies[index];
          //Convierte cualquier widget en uno clickeable
          return GestureDetector(
            onTap: () => Navigator.pushNamed(context, 'detalles_page'),
            //Un container con los bordes redondeados
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: FadeInImage(
                placeholder: AssetImage('assets/no_image.png'),
                image: NetworkImage(movie.fullPosterImg),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
