import 'package:flutter/material.dart';

class MovieSliderWidget extends StatelessWidget {
  const MovieSliderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 250,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Populares',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 5),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 20,
              itemBuilder: (_, int index) {
                return MoviePoster();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MoviePoster extends StatelessWidget {
  const MoviePoster({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 170,
      margin: EdgeInsets.all(10),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, 'detalles_page'),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: FadeInImage(
                placeholder: AssetImage('no_image.png'),
                image: NetworkImage(
                  'https://m.media-amazon.com/images/I/61GWK6zG6OL._AC_SL1098_.jpg',
                ),
                height: 170,
                width: 120,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 1),
          Text('Spider-Man', maxLines: 2, overflow: TextOverflow.clip),
        ],
      ),
    );
  }
}
