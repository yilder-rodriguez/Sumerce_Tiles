/// Insignias que se ganan en cada cancion segun el puntaje.
enum Insignia {
  barro('Barro', 1),
  cafe('Café', 500),
  orquidea('Orquídea', 1000),
  esmeralda('Esmeralda', 1500),
  condor('Cóndor', 2000),
  dorado('Dorado', 2500);

  const Insignia(this.nombre, this.desde);

  final String nombre;
  final int desde;

  /// La mas alta que alcanza ese puntaje, o null si no hay ninguna.
  static Insignia? paraPuntos(int puntos) {
    Insignia? ganada;
    for (final insignia in values) {
      if (puntos >= insignia.desde) ganada = insignia;
    }
    return ganada;
  }

  /// La que sigue despues de ese puntaje, o null si ya tiene la mas alta.
  static Insignia? siguiente(int puntos) {
    for (final insignia in values) {
      if (puntos < insignia.desde) return insignia;
    }
    return null;
  }
}
