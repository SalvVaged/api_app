class Generation {
  final String name;
  final String url;

  Generation({required this.name, required this.url});

  String get id {
    final partes = url.split('/');
    return partes[partes.length - 2];
  }

  String get displayName {
    final regiones = {
      'i': 'Kanto',
      'ii': 'Johto',
      'iii': 'Hoenn',
      'iv': 'Sinnoh',
      'v': 'Unova',
      'vi': 'Kalos',
      'vii': 'Alola',
      'viii': 'Galar',
      'ix': 'Paldea',
    };
    final romano = name.split('-').last.toLowerCase();
    return regiones[romano] ?? name;
  }

  factory Generation.fromJson(Map<String, dynamic> json) {
    return Generation(
      name: json['name'],
      url: json['url'],
    );
  }

  String get regionImage {
  final imagenes = {
    'i': 'assets/images/150.png', //Mewtwo
    'ii': 'assets/images/250.png', //Ho-oh
    'iii': 'assets/images/384.png', //Rayquaza, mi favorito de esta lista
    'iv': 'assets/images/493.png', //Arceus
    'v': 'assets/images/646_f2.png', //Kyurem Blanco
    'vi': 'assets/images/718.png', //50% Zygarde
    'vii': 'assets/images/800.png', //Necrozma, probablemente debi haber usado a ultra...
    'viii': 'assets/images/888_f2.png', //Zacian, corona? no se mucho de post alola
    'ix': 'assets/images/1007.png', //Koraedon
  };
  final romano = name.split('-').last.toLowerCase();
  return imagenes[romano] ?? 'assets/images/main.png'; //no tengo otra que haga esto XDDD
}
}