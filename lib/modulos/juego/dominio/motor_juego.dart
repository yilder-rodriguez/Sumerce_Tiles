import '../../../nucleo/constantes.dart';
import 'ficha.dart';

enum EstadoPartida { jugando, perdida }

enum ResultadoToque { ignorado, perfecto, bien, fallo }

/// Reglas del juego. No sabe de pantallas ni de sonido.
///
/// La cancion se repite sin fin, cada vez mas rapida. Se pierde al tocar otro
/// carril o al dejar pasar una ficha.
class MotorJuego {
  MotorJuego({required List<Ficha> fichas, required this.tiempoVisible})
      : _fichas = fichas,
        _maximo = fichas.fold(0, (suma, f) => suma + _valorCompleto(f));

  List<Ficha> _fichas;
  final double tiempoVisible;
  final double _maximo;

  EstadoPartida _estado = EstadoPartida.jugando;
  int _vuelta = 0;
  int _siguiente = 0;
  int _racha = 0;
  double _acumulado = 0;
  Ficha? _sostenida;

  EstadoPartida get estado => _estado;
  List<Ficha> get fichas => _fichas;

  /// Posicion de la ficha que toca ahora.
  int get siguiente => _siguiente;
  int get racha => _racha;

  /// Veces que ya se completo la cancion.
  int get vuelta => _vuelta;
  Ficha? get sostenida => _sostenida;

  double get avance => fichas.isEmpty ? 0 : _siguiente / fichas.length;

  /// Estrellas de esta vuelta: vuelven a cero cuando la cancion se repite.
  int get estrellas => (avance * estrellasMaximas).floor();

  /// Estrellas de la partida: con una vuelta completa ya son todas.
  int get estrellasGanadas => _vuelta > 0 ? estrellasMaximas : estrellas;

  /// Cada vuelta vale lo mismo en todas las canciones, y se van sumando.
  int get puntaje {
    return _maximo == 0 ? 0 : (_acumulado / _maximo * puntosPorVuelta).round();
  }

  double get velocidad {
    return 1 + aumentoPorEstrella * (_vuelta * estrellasMaximas + estrellas);
  }

  /// Dice si ya se toco todo y paso el descanso antes de repetir.
  bool terminoVuelta(double tiempo) {
    return fichas.isNotEmpty &&
        _siguiente == fichas.length &&
        _sostenida == null &&
        tiempo >= fichas.last.fin + descansoVuelta;
  }

  /// Repite la cancion sin perder el puntaje ni la racha.
  ///
  /// Recibe las mismas [fichas], que pueden venir en otros carriles.
  void empezarVuelta(List<Ficha> fichas) {
    _fichas = fichas;
    _vuelta++;
    _siguiente = 0;
  }

  static double _valorCompleto(Ficha ficha) {
    return ficha.esLarga ? 1 + valorSostenida : 1;
  }

  /// Revisa si se paso una ficha. Se llama en cada cuadro.
  void avanzar(double tiempo) {
    if (_estado != EstadoPartida.jugando) return;
    final sostenida = _sostenida;
    if (sostenida != null && tiempo >= sostenida.fin) soltar(sostenida.fin);
    if (_siguiente == fichas.length) return;
    final limite = fichas[_siguiente].tiempo + tiempoVisible * .3;
    if (tiempo > limite) _estado = EstadoPartida.perdida;
  }

  ResultadoToque tocar(int carril, double tiempo) {
    if (_estado != EstadoPartida.jugando || _siguiente == fichas.length) {
      return ResultadoToque.ignorado;
    }
    final ficha = fichas[_siguiente];
    final falta = ficha.tiempo - tiempo;
    if (falta > tiempoVisible * .7) return ResultadoToque.ignorado;
    if (ficha.carril != carril) {
      _estado = EstadoPartida.perdida;
      return ResultadoToque.fallo;
    }
    if (_sostenida != null) soltar(tiempo);
    final perfecto = falta.abs() <= margenPerfecto;
    _acumulado += perfecto ? 1 : valorBien;
    _racha = perfecto ? _racha + 1 : 0;
    _siguiente++;
    if (ficha.esLarga) _sostenida = ficha;
    return perfecto ? ResultadoToque.perfecto : ResultadoToque.bien;
  }

  /// Suma el extra segun cuanto se mantuvo la ficha larga.
  void soltar(double tiempo) {
    final ficha = _sostenida;
    if (ficha == null) return;
    _sostenida = null;
    final parte = (tiempo - ficha.tiempo) / ficha.duracion;
    _acumulado += valorSostenida * parte.clamp(0, 1);
  }
}
