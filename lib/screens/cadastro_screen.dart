import 'package:flutter/material.dart';

import '../models/musica_model.dart';
import '../service/musica_service.dart';

class CadastroScreen extends StatefulWidget {

  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState()
      => _CadastroScreenState();
}

class _CadastroScreenState
    extends State<CadastroScreen> {

  final artistaController =
      TextEditingController();

  final musicaController =
      TextEditingController();

  final generoController =
      TextEditingController();
  

  final service =
      MusicaService();

  Future salvar() async {

    Musica musica = Musica(
      nomeMusica:
          musicaController.text,
      artista:
          artistaController.text,
      genero:
          generoController.text,
    );

    bool sucesso =
        await service.cadastrarMusica(
            musica);

    if (!mounted) return;

    if (sucesso) {

      Navigator.pop(
        context,
        true,
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
              Text("Erro ao salvar"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text("Nova Música"),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: artistaController,
              decoration: InputDecoration(
                labelText: "Artista",
                filled: true,
               fillColor: Colors.grey.shade900,
               border: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(15),
    ),
  ),
),

            const SizedBox(height: 15),

            TextField(
              controller:
                  musicaController,
              decoration:
                  const InputDecoration(
                labelText: "Música",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  generoController,
              decoration:
                  const InputDecoration(
                labelText: "Gênero",
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(

              width:
                  double.infinity,

              child: ElevatedButton(

                onPressed: salvar,

                child: const Text(
                  "SALVAR",
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}