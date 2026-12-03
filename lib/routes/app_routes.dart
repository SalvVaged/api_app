import 'package:material_ui/material_ui.dart';
import '../screens/home_screen.dart';
import '../placeholders/details_screen.dart';
import '../placeholders/info_screen.dart';
import '../models/pokemon_model.dart';
import '../screens/generation_screen.dart';
import '../models/generation.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case '/details':
        final pokemon = settings.arguments as Pokemon;
        return MaterialPageRoute(
          builder: (_) => DetailsScreen(pokemon: pokemon),
        );
      case '/info':
        return MaterialPageRoute(builder: (_) => const InfoScreen());
      case '/generation':
        final generation = settings.arguments as Generation;
        return MaterialPageRoute(
          builder: (_) => GenerationScreen(generation: generation),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Ruta no encontrada')),
          ),
        );
    }
  }
}