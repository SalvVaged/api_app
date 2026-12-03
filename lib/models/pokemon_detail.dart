import '../utils/translations.dart';

class PokemonDetail {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final Map<String, int> baseStats;
  final List<String> abilities;
  final double height;
  final double weight;
  final String description;
  final String genus;

  PokemonDetail({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.baseStats,
    required this.abilities,
    required this.height,
    required this.weight,
    required this.description,
    required this.genus,
  });

  factory PokemonDetail.fromJson(
    Map<String, dynamic> pokemon,
    Map<String, dynamic> species,
  ) {
    final typesList = (pokemon['types'] as List)
    .map((t) => typesES[t['type']['name']] ?? t['type']['name'] as String)
    .toList();

    final stats = <String, int>{};
    for (final s in pokemon['stats']) {
      final nombreIngles = s['stat']['name'] as String;
      final nombreEspanol = statES[nombreIngles] ?? nombreIngles;
      stats[nombreEspanol] = s['base_stat'];
      }
    final abilitiesList = (pokemon['abilities'] as List)
        .map((a) => a['ability']['name'] as String)
        .toList();

    String desc = 'No description available.';
    for (final entry in species['flavor_text_entries']) {
      if (entry['language']['name'] == 'es') {
        desc = (entry['flavor_text'] as String)
            .replaceAll('\n', ' ')
            .replaceAll('\f', ' ');
        break;
      }
    }

    String gen = 'Pokemon';
    for (final g in species['genera']) {
      if (g['language']['name'] == 'es') {
        gen = g['genus'];
        break;
      }
    }

    final art = pokemon['sprites']['other']['official-artwork']['front_default'];
    final image = art ?? pokemon['sprites']['front_default'];

    return PokemonDetail(
      id: pokemon['id'],
      name: pokemon['name'],
      imageUrl: image,
      types: typesList, 
      baseStats: stats,
      abilities: abilitiesList,
      height: (pokemon['height'] as num).toDouble(),
      weight: (pokemon['weight'] as num).toDouble(),
      description: desc,
      genus: gen,
    );
  }
}