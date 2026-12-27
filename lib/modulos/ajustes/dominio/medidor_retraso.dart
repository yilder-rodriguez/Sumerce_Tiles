/// Compara los toques del jugador con los golpes que suenan.
class MedidorRetraso {
  static const int toquesNecesarios = 6;
  static const int _maximoMs = 400;

  final List<int> _golpes = [];
  final List<int> _diferencias = [];

  int get faltan => toquesNecesarios - _diferencias.length;
  bool get listo => faltan <= 0;

  void anotarGolpe(int ms) => _golpes.add(ms);

  void anotarToque(int ms) {
    if (_golpes.isEmpty || listo) return;
    _diferencias.add(ms - _golpes.last);
  }

  /// Usa el valor del medio, para que un toque malo no dane la medida.
  int get retrasoMs {
    if (_diferencias.isEmpty) return 0;
    final ordenadas = [..._diferencias]..sort();
    final medio = ordenadas.length ~/ 2;
    final valor = ordenadas.length.isOdd
        ? ordenadas[medio]
        : (ordenadas[medio - 1] + ordenadas[medio]) ~/ 2;
    return valor.clamp(0, _maximoMs);
  }
}
