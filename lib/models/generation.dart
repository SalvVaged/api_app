class Generation {
  final String name;
  final String url;

  Generation({required this.name, required this.url});

  String get id {
    final partes = url.split('/');
    return partes[partes.length - 2];
  }

  String get displayName {
    final roman = {
      'i': 'Kanto', 'ii': 'Johto', 'iii': 'Hoenn', 'iv': 'Sinnoh', 'v': 'Unova',
      'vi': 'Kalos', 'vii': 'Alola', 'viii': 'Galar', 'ix': 'Paldea'
    };
    return roman[name] ?? name;
  }

  factory Generation.fromJson(Map<String, dynamic> json) {
    return Generation(name: json['name'], url: json['url']);
  }
}