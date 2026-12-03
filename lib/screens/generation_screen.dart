import 'package:material_ui/material_ui.dart';
import '../models/generation.dart';
import '../models/pokemon_model.dart';
import '../services/api_service.dart';
import '../themes/app_theme.dart';
import '../widgets/pokemon_card.dart';

class GenerationScreen extends StatefulWidget {
  final Generation generation;

  const GenerationScreen({super.key, required this.generation});

  @override
  State<GenerationScreen> createState() => _GenerationScreenState();
}

class _GenerationScreenState extends State<GenerationScreen> {
  final PokeApiService _service = PokeApiService();
  late Future<List<Pokemon>> _pokemonFuture;

  @override
  void initState() {
    super.initState();
    _pokemonFuture = _service.getPokemonByGeneration(widget.generation.id);
  }

  Future<void> _reload() async {
    setState(() {
      _pokemonFuture = _service.getPokemonByGeneration(widget.generation.id);
    });
    await _pokemonFuture;
  }

  void _goToDetails(Pokemon pokemon) {
    Navigator.pushNamed(context, '/details', arguments: pokemon);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.generation.displayName),
      ),
      body: FutureBuilder<List<Pokemon>>(
        future: _pokemonFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return _buildError();
          }
          final pokemons = snapshot.data ?? [];
          if (pokemons.isEmpty) {
            return const Center(child: Text('No hay Pokémon en esta generación'));
          }
          return RefreshIndicator(
            onRefresh: _reload,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: pokemons.length,
              itemBuilder: (context, index) {
                final pokemon = pokemons[index];
                return PokemonCard(
                  pokemon: pokemon,
                  onTap: () => _goToDetails(pokemon),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.cloud_off, size: 64, color: AppTheme.textLight),
          const SizedBox(height: 16),
          const Text('No se pudieron cargar los Pokémon'),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _reload,
            icon: const Icon(Icons.refresh),
            label: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }
}