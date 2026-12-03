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
                  'Eduardo Hernández', showIcon: true),
                const SizedBox(width: 24),
                _buildDeveloperCard(
                  context,
                  'Ricardo Noriega', assetImage: 'assets/images/main.png'), //por alguna razon imgur dejaba de funcionar de la nada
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
                      'PokéVault',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Aplicación móvil desarrollada como proyecto final sobre APIs para Programacion III.',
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

  Widget _buildDeveloperCard(
    BuildContext context,
    String name, {
    String? assetImage,
    bool showIcon = false,}) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundImage: assetImage != null ? AssetImage(assetImage) : null,
          child: showIcon ? const Icon(Icons.person, size: 40) : null,
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}