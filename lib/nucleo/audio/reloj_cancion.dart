/// Lleva el tiempo de la cancion de forma suave.
///
/// El sonido avisa su posicion a saltos. Este reloj avanza en cada cuadro y se
/// corrige solo cuando llega una posicion nueva, para que nada tiemble.
class RelojCancion {
  static const double _desfaseMaximo = 0.25;
  static const double _correccion = 0.15;

  double velocidad = 1;
  double _tiempo = 0;
  double _ultimaPosicion = 0;

  double get tiempo => _tiempo;

  void avanzar(double segundos, double posicionReal) {
    _tiempo += segundos * velocidad;
    final diferencia = posicionReal - _tiempo;
    if (diferencia.abs() > _desfaseMaximo) {
      _tiempo = posicionReal;
    } else if (posicionReal != _ultimaPosicion) {
      _tiempo += diferencia * _correccion;
    }
    _ultimaPosicion = posicionReal;
  }
}
