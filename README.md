
# PokéVault

Aplicación móvil de Flutter para explorar Pokémon por generación. Los datos se consultan desde [PokeAPI](https://pokeapi.co/) y la interfaz está en español.

## Funcionalidades

- Consulta las nueve generaciones y muestra una imagen de un Pokémon representativo para cada una.
- Explora los Pokémon de una generación y actualiza las listas deslizando hacia abajo.
- Abre la ficha de un Pokémon para ver su imagen, tipos, descripción, altura, peso, estadísticas base y habilidades.
- Muestra mensajes de carga y permite reintentar cuando falla una consulta.
- Incluye una pantalla «Acerca de» con información del proyecto y sus desarrolladores.


## Authors

- [Ricardo Noriega](https://www.github.com/SalvVaged)
- [Eduardo Hernández](https://www.github.com/Eduardoahs)


## Requisitos

- Flutter instalado y configurado.
- Una versión de Dart compatible con la restricción `^3.14.0` de `pubspec.yaml`.
- Conexión a Internet para consultar PokeAPI y cargar las imágenes remotas de Pokémon.

## Ejecutar el proyecto

Desde la raíz del repositorio:

```bash
flutter pub get
flutter run
```

Para comprobar el análisis estático:

```bash
flutter analyze
```


## APK

[PokéVault](https://drive.google.com/file/d/1soGuQ9ViYTK_EiMoDR8O7awouGf63y1g/view?usp=drive_link)
