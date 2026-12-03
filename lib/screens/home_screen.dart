import 'package:material_ui/material_ui.dart';
import '../models/generation.dart';
import '../services/api_service.dart';
import '../themes/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PokeApiService _service = PokeApiService();
  late Future<List<Generation>> _generationsFuture;

  @override
  void initState() {
    super.initState();
    _generationsFuture = _service
      .getGenerations()
      .then((generations) => generations.cast<Generation>());
  }

  Future<void> _reload() async {
    setState(() {
        _generationsFuture = _service
          .getGenerations()
          .then((generations) => generations.cast<Generation>());
    });
    await _generationsFuture;
  }

  void _goToInfo() {
    Navigator.pushNamed(context, '/info');
  }

  void _goToGeneration(Generation generation) {
    Navigator.pushNamed(
      context,
      '/generation',
      arguments: generation,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex'), centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Acerca de',
            onPressed: _goToInfo,
          ),
        ],
      ),
      body: FutureBuilder<List<Generation>>(
        future: _generationsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return _buildError();
          }
          return _buildGenerationList(snapshot.data ?? []);
        },
      ),
    );
  }

  Widget _buildGenerationList(List<Generation> generations) {
    return RefreshIndicator(
      onRefresh: _reload,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: generations.length,
        itemBuilder: (context, index) {
          final gen = generations[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.transparent,
                backgroundImage: AssetImage(gen.regionImage),
              ),
              title: Text(
                gen.displayName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Ver Pokémon de esta generación'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _goToGeneration(gen),
            ),
          );
        },
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 64, color: AppTheme.textLight),
            const SizedBox(height: 16),
            const Text(
              'No se pudo cargar la Pokédex',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _reload,
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }
}