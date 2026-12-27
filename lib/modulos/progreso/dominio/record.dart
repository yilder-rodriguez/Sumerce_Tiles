import 'dart:math';

/// Lo mejor que ha hecho el jugador en una cancion.
class RecordCancion {
  const RecordCancion({this.puntos = 0, this.estrellas = 0});

  factory RecordCancion.desdeMapa(Map<String, dynamic> mapa) {
    return RecordCancion(
      puntos: mapa['puntos'] as int? ?? 0,
      estrellas: mapa['estrellas'] as int? ?? 0,
    );
  }

  final int puntos;
  final int estrellas;

  /// Se queda con lo mejor de los dos.
  RecordCancion mejorCon(RecordCancion otro) {
    return RecordCancion(
      puntos: max(puntos, otro.puntos),
      estrellas: max(estrellas, otro.estrellas),
    );
  }

  Map<String, dynamic> aMapa() => {'puntos': puntos, 'estrellas': estrellas};
}
