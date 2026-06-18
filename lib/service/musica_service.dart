import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/musica_model.dart';

class MusicaService {

  final String baseUrl =
      "https://x8ki-letl-twmt.n7.xano.io/api:HqEeMKk8";

  Future<List<Musica>> buscarMusicas() async {

    try {

      final response = await http.get(
        Uri.parse("$baseUrl/musicas"),
      );

      print("GET STATUS: ${response.statusCode}");
      print("GET BODY: ${response.body}");

      if (response.statusCode == 200) {

        final List dados =
            jsonDecode(response.body);

        return dados
            .map((e) => Musica.fromJson(e))
            .toList();
      }

      return [];

    } catch (e) {

      print("ERRO GET: $e");
      return [];
    }
  }

  Future<bool> cadastrarMusica(
      Musica musica) async {

    try {

      final response = await http.post(
        Uri.parse("$baseUrl/musicas"),

        headers: {
          "Content-Type": "application/json",
        },

        body: jsonEncode({
          "nome_musica": musica.nomeMusica,
          "nome_artista": musica.artista,
          "genero": musica.genero,
        }),
      );

      print("POST STATUS: ${response.statusCode}");
      print("POST BODY: ${response.body}");

      return response.statusCode == 200 ||
             response.statusCode == 201;

    } catch (e) {

      print("ERRO POST: $e");
      return false;
    }
  }
}