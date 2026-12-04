import 'package:material_ui/material_ui.dart';

Color typeColors(String type) {
  switch (type.trim().toLowerCase()) {
    case 'normal': return const Color(0xFFA8A77A);
    case 'fuego': return const Color(0xFFEE8130);
    case 'agua': return const Color(0xFF6390F0);
    case 'eléctrico': return const Color(0xFFF7D02C);
    case 'planta': return const Color(0xFF7AC74C);
    case 'hielo': return const Color(0xFF96D9D6);
    case 'lucha': return const Color(0xFFC22E28);
    case 'veneno': return const Color(0xFFA33EA1);
    case 'tierra': return const Color(0xFFE2BF65);
    case 'volador': return const Color(0xFFA98FF3);
    case 'psíquico': return const Color(0xFFF95587);
    case 'bicho': return const Color(0xFFA6B91A);
    case 'roca': return const Color(0xFFB6A136);
    case 'fantasma': return const Color(0xFF735797);
    case 'dragón': return const Color(0xFF6F35FC);
    case 'siniestro': return const Color(0xFF705746);
    case 'acero': return const Color(0xFFB7B7CE);
    case 'hada': return const Color(0xFFD685AD);
    default: return const Color(0xFF64748B);
  }
}