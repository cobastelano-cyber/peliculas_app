import 'package:flutter/material.dart';

class CastingCardWidget extends StatelessWidget {
  const CastingCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 180,
      color: Colors.red,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (_, int index) {
          return CastCard();
        },
      ),
    );
  }
}

class CastCard extends StatelessWidget {
  const CastCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      width: 110,
      height: 100,
      //color: Colors.blue,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: FadeInImage(
              placeholder: AssetImage('no_image.png'),
              image: NetworkImage(
                'https://m.media-amazon.com/images/I/61GWK6zG6OL._AC_SL1098_.jpg',
              ),
              height: 150,
            ),
          ),
          SizedBox(height: 5),
          Expanded(
            child: Text(
              'Andrew Garfield',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
