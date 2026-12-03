import 'package:material_ui/material_ui.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acerca de'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDeveloperCard(
                  context,
                  'Eduardo Hernández',
                  'https://i.imgur.com/8Q2mX9r.png',
                ),
                const SizedBox(width: 24),
                _buildDeveloperCard(
                  context,
                  'Ricardo Noriega',
                  'https://i.imgur.com/8Q2mX9r.png',
                ),
              ],
            ),
            const SizedBox(height: 32),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'PokéApp',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Aplicación móvil desarrollada como proyecto final para Programacion III.',
                      textAlign: TextAlign.center,
                    ),
                    const Divider(height: 32),
                    const ListTile(
                      leading: Icon(Icons.info_outline),
                      title: Text('Versión'),
                      subtitle: Text('1.0.0'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.school),
                      title: Text('Materia'),
                      subtitle: Text('Programacion III'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.api),
                      title: Text('API Utilizada'),
                      subtitle: Text('PokeAPI'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeveloperCard(BuildContext context, String name, String imageUrl) {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundImage: NetworkImage(imageUrl),
        ),
        const SizedBox(height: 12),
        Text(
          name,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const Text(
          'Desarrollador',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}