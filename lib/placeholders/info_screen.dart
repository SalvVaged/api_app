// STUB temporal - Persona 2 lo reemplazará con la ficha del desarrollador
import 'package:material_ui/material_ui.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      body: const Center(
        child: Text('Ficha del desarrollador (pendiente Persona 2)'),
      ),
    );
  }
}