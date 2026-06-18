class Musica {
  final String nomeMusica;
  final String artista;
  final String genero;

  Musica({
    required this.nomeMusica,
    required this.artista,
    required this.genero,
  });

  factory Musica.fromJson(Map<String, dynamic> json) {
    return Musica(
      nomeMusica: json['nome_musica'],
      artista: json['nome_artista'],
      genero: json['genero'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nome_musica': nomeMusica,
      'nome_artista': artista,
      'genero': genero,
    };
  }
}