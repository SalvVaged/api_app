import 'dart:convert';
import 'package:api_app/models/generation.dart';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';

class PokeApiService {
  static const String baseUrl = 'https://pokeapi.co/api/v2';

  Future<List<Pokemon>> getPokemonList({int limit = 20, int offset = 0}) async {
    final response = await http.get(
      Uri.parse('$baseUrl/pokemon?limit=$limit&offset=$offset'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];
      return results.map((json) => Pokemon.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar la lista de Pokémon');
    }
  }
  Future<List<Generation>> getGenerations() async {
  final response = await http.get(
    Uri.parse('$baseUrl/generation?limit=9'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    final List results = data['results'];
    return results.map((json) => Generation.fromJson(json)).toList();
  } else {
    throw Exception('Error al cargar generaciones');
  }
}

/// Obtiene los Pokémon de una generación específica
/// Devuelve una lista de objetos Pokemon (reutilizas tu modelo)
Future<List<Pokemon>> getPokemonByGeneration(String generationId) async {
  final response = await http.get(
    Uri.parse('$baseUrl/generation/$generationId/'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    final List species = data['pokemon_species'];
    // Cada species tiene {name, url}; lo mapeamos a tu modelo Pokemon
    return species.map((json) {
      return Pokemon(
        name: json['name'],
        url: json['url'].replaceAll('pokemon-species', 'pokemon'),
        // ↑ OJO: la URL de species apunta a /pokemon-species/123/
        // pero para la imagen necesitas el ID, que es el mismo.
        // Puedes ajustar el modelo Pokemon si quieres.
      );
    }).toList();
  } else {
    throw Exception('Error al cargar Pokémon de la generación');
  }
}
}