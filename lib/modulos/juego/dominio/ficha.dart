/// Una tecla que cae. Los tiempos van en segundos de la cancion.
class Ficha {
  const Ficha({required this.tiempo, required this.carril, this.duracion = 0});

  /// Lee el formato de notas.json: [milisegundo, carril, duracion].
  factory Ficha.desdeLista(List<dynamic> datos) {
    return Ficha(
      tiempo: (datos[0] as num) / 1000,
      carril: datos[1] as int,
      duracion: (datos[2] as num) / 1000,
    );
  }

  final double tiempo;
  final int carril;
  final double duracion;

  bool get esLarga => duracion > 0;
  double get fin => tiempo + duracion;

  /// La misma ficha en otro carril.
  Ficha enCarril(int carril) {
    return Ficha(tiempo: tiempo, carril: carril, duracion: duracion);
  }
}
