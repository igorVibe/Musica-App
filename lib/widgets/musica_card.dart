import 'package:flutter/material.dart';

class MusicaCard extends StatelessWidget {

  final String musica;
  final String artista;
  final String genero;

  const MusicaCard({

    super.key,

    required this.musica,
    required this.artista,
    required this.genero,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 8,
      ),

      decoration: BoxDecoration(

        color: const Color(0xFF181818),

        borderRadius:
            BorderRadius.circular(15),
      ),

      child: ListTile(

        leading: Container(

          width: 55,
          height: 55,

          decoration: BoxDecoration(

            color: const Color(
                0xFF1DB954),

            borderRadius:
                BorderRadius.circular(10),
          ),

          child: const Icon(
            Icons.music_note,
            color: Colors.black,
          ),
        ),

        title: Text(

          musica,

          style: const TextStyle(

            fontWeight:
                FontWeight.bold,

            color: Colors.white,
          ),
        ),

        subtitle: Text(

          artista,

          style: TextStyle(
            color: Colors.grey[400],
          ),
        ),

        trailing: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.favorite_border,
              color: Colors.white,
            ),

            Text(
              genero,
              style: const TextStyle(
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}