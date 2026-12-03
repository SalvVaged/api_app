import 'dart:convert';
import 'package:api_app/models/generation.dart';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';
import '../models/pokemon_detail.dart';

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

  Future<List<Pokemon>> getPokemonByGeneration(String generationId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/generation/$generationId/'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List species = data['pokemon_species'];
      return species.map((json) {
        return Pokemon(
          name: json['name'],
          url: json['url'].replaceAll('pokemon-species', 'pokemon'),
        );
      }).toList();
    } else {
      throw Exception('Error al cargar Pokémon de la generación');
    }
  }

  Future<PokemonDetail> getPokemonDetail(int id) async {
    final responses = await Future.wait([
      http.get(Uri.parse('$baseUrl/pokemon/$id')),
      http.get(Uri.parse('$baseUrl/pokemon-species/$id')),
    ]);

    if (responses[0].statusCode != 200 || responses[1].statusCode != 200) {
      throw Exception('Error al cargar los detalles del Pokémon');
    }

    final pokemonJson = jsonDecode(responses[0].body) as Map<String, dynamic>;
    final speciesJson = jsonDecode(responses[1].body) as Map<String, dynamic>;

    return PokemonDetail.fromJson(pokemonJson, speciesJson);
  }
}