import 'package:flutter/material.dart';

import '../models/musica_model.dart';
import '../service/musica_service.dart';
import '../widgets/musica_card.dart';
import 'cadastro_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState()
      => _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  final service =
      MusicaService();

  List<Musica> musicas = [];

  @override
  void initState() {

    super.initState();

    carregarMusicas();
  }

  Future carregarMusicas() async {

    musicas =
        await service.buscarMusicas();

    setState(() {});
  }

 @override
Widget build(BuildContext context) {
  return Scaffold(

    appBar: AppBar(
      title: const Text(
        "Musicfy",
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),

    floatingActionButton: FloatingActionButton(
      backgroundColor: const Color(0xFF1DB954),

      child: const Icon(
        Icons.add,
        color: Colors.black,
      ),

      onPressed: () async {
        final resultado =
            await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const CadastroScreen(),
          ),
        );

        if (resultado == true) {
          carregarMusicas();
        }
      },
    ),

    body: Column(

      children: [

        Padding(
          padding:
              const EdgeInsets.all(15),

          child: TextField(

            decoration: InputDecoration(

              hintText:
                  "Pesquisar música",

              prefixIcon:
                  const Icon(Icons.search),

              filled: true,

              fillColor:
                  Colors.grey.shade900,

              border:
                  OutlineInputBorder(

                borderRadius:
                    BorderRadius.circular(30),

                borderSide:
                    BorderSide.none,
              ),
            ),
          ),
        ),

        const Padding(

          padding:
              EdgeInsets.symmetric(
                  horizontal: 15),

          child: Align(

            alignment:
                Alignment.centerLeft,

            child: Text(

              "Suas músicas",

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        Expanded(

          child: ListView.builder(

            itemCount: musicas.length,

            itemBuilder:
                (context,index){

              final musica =
                  musicas[index];

              return MusicaCard(

                musica:
                    musica.nomeMusica,

                artista:
                    musica.artista,

                genero:
                    musica.genero,
              );
            },
          ),
        ),
      ],
    ),
  );
}
    }