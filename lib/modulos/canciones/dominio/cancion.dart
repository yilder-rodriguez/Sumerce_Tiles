enum Categoria {
  colombiana('Colombiana'),
  internacional('Internacional');

  const Categoria(this.nombre);

  final String nombre;
}

enum Nivel {
  suave('Suave', 1, 1.6),
  normal('Normal', 2, 1.25),
  duro('Duro', 3, 1.05);

  const Nivel(this.nombre, this.teclas, this.tiempoVisible);

  final String nombre;

  /// Cuantas teclitas llenas muestra en la lista.
  final int teclas;

  /// Segundos que tarda una ficha en bajar desde arriba hasta la linea.
  final double tiempoVisible;
}

class Cancion {
  const Cancion({
    required this.id,
    required this.titulo,
    required this.artista,
    required this.lugar,
    required this.categoria,
    required this.nivel,
    required this.dato,
    required this.indice,
    this.foto,
  });

  factory Cancion.desdeMapa(Map<String, dynamic> mapa, int indice) {
    return Cancion(
      id: mapa['id'] as String,
      titulo: mapa['titulo'] as String,
      artista: mapa['artista'] as String,
      lugar: mapa['lugar'] as String,
      categoria: Categoria.values.byName(mapa['categoria'] as String),
      nivel: Nivel.values.byName(mapa['nivel'] as String),
      dato: mapa['dato'] as String,
      foto: mapa['foto'] as String?,
      indice: indice,
    );
  }

  final String id;
  final String titulo;
  final String artista;
  final String lugar;
  final Categoria categoria;
  final Nivel nivel;

  /// Dato curioso del lugar, para la pantalla de carga.
  final String dato;

  /// Nombre del archivo de la foto dentro de su carpeta, si tiene.
  final String? foto;

  /// Posicion en el catalogo. Escoge el color del cielo.
  final int indice;

  String get carpeta => 'assets/canciones/$id';
  String get rutaAudio => '$carpeta/audio.ogg';
  String get rutaNotas => '$carpeta/notas.json';
  String? get rutaFoto => foto == null ? null : '$carpeta/$foto';
}
