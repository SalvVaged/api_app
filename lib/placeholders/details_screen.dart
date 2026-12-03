// STUB temporal - Persona 2 lo reemplazará con la pantalla real
import 'package:material_ui/material_ui.dart';
import '../models/pokemon_model.dart';

class DetailsScreen extends StatelessWidget {
  final Pokemon pokemon;
  const DetailsScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pokemon.name.toUpperCase())),
      body: Center(
        child: Text('Detalle de ${pokemon.name} (pendiente Persona 2)'),
      ),
    );
  }
}