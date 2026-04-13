import 'package:flutter/material.dart';
import 'package:peliculas_app/widgets/casting_card_widget.dart';

class DetallesPage extends StatelessWidget {
  const DetallesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Container(
                color: Colors.black45,
                width: double.infinity,
                child: Text(
                  'Spider-Man',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              background: FadeInImage(
                placeholder: AssetImage('no_image.png'),
                image: NetworkImage(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS47vw0iy7Juqt4tzFgq8edHGyDP_lX3KCNag&s',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              PosteryTitulo(),
              Sinopsis(),
              Sinopsis(),
              Sinopsis(),
              CastingCardWidget(),
            ]),
          ),
        ],
      ),
    );
  }
}

class PosteryTitulo extends StatelessWidget {
  const PosteryTitulo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 20),
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: FadeInImage(
              placeholder: AssetImage('no_image.png'),
              image: NetworkImage(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5SgR9qLWU4ta7sSa5LosjygyiHv8bWwLGMw&s',
              ),
              height: 150,
              width: 100,
            ),
          ),
          SizedBox(width: 25),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'The Amazing Spider-man',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                'Titulo original de la pelicula',
                style: TextStyle(fontSize: 12, color: Colors.grey),
                overflow: TextOverflow.ellipsis,
              ),
              Row(
                children: [
                  Icon(Icons.star_outline, color: Colors.grey),
                  SizedBox(width: 5),
                  Text('Voto pelicula', style: TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Sinopsis extends StatelessWidget {
  const Sinopsis({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Text(
        'Peter Parker lleva una vida normal como estudiante de secundaria, pero su vida cambia cuando es mordido por una araña genéticamente modificada. Ahora tiene superpoderes y debe usarlos para proteger a la ciudad de los villanos.',
        style: Theme.of(context).textTheme.bodyMedium,
        textAlign: TextAlign.justify,
      ),
    );
  }
}
