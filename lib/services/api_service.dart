import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';
import '../models/generation.dart';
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

  Future<List<Object?>> getGenerations() async {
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
          url: json['url'],
        );
      }).toList();
    } else {
      throw Exception('Error al cargar Pokémon de la generación');
    }
  }

  Future<PokemonDetail> getPokemonDetail(String idOrName) async {
    final pokemonResponse = await http.get(
      Uri.parse('$baseUrl/pokemon/$idOrName'),
    );

    if (pokemonResponse.statusCode != 200) {
      throw Exception('Error al cargar detalle del Pokémon');
    }

    final pokemonData = jsonDecode(pokemonResponse.body);
    final id = pokemonData['id'];
    final speciesResponse = await http.get(
      Uri.parse('$baseUrl/pokemon-species/$id/'),
    );

    if (speciesResponse.statusCode != 200) {
      throw Exception('Error al cargar la especie del Pokémon');
    }

    final speciesData = jsonDecode(speciesResponse.body);
    return PokemonDetail.fromJson(pokemonData, speciesData);
  }
}