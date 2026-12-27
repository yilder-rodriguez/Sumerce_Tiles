import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../nucleo/audio/reloj_cancion.dart';
import '../../../nucleo/audio/servicio_audio.dart';
import '../../ajustes/ajustes.dart';
import '../../canciones/canciones.dart';
import '../../progreso/progreso.dart';
import '../datos/repositorio_fichas.dart';
import '../dominio/ficha.dart';
import '../dominio/mezclador.dart';
import '../dominio/motor_juego.dart';

enum FaseJuego { cargando, error, conteo, jugando, pausa, perdida }

/// Une las reglas, el sonido y la pantalla durante una partida.
class JuegoControlador extends ChangeNotifier {
  JuegoControlador({
    required this.cancion,
    required ServicioAudio audio,
    required AjustesControlador ajustes,
    required ProgresoControlador progreso,
    required RepositorioFichas repositorio,
  })  : _audio = audio,
        _ajustes = ajustes,
        _progreso = progreso,
        _repositorio = repositorio;

  static const Duration _pasoConteo = Duration(milliseconds: 650);
  static const int _tocadasVisibles = 4;
  static const List<String> _frases = [
    '¡Eso!',
    '¡Qué berraquera!',
    '¡Wepa!',
    '¡Muy bien, sumerce!',
  ];

  final Cancion cancion;
  final ServicioAudio _audio;
  final AjustesControlador _ajustes;
  final ProgresoControlador _progreso;
  final RepositorioFichas _repositorio;
  final Random _azar = Random();

  /// Cambia en cada cuadro. Solo lo escucha el pintor de fichas.
  final ValueNotifier<double> tiempo = ValueNotifier(0);

  List<Ficha> _fichas = const [];
  late MotorJuego _motor = _nuevoMotor();
  RelojCancion _reloj = RelojCancion();
  Timer? _conteo;
  FaseJuego _fase = FaseJuego.cargando;
  int _numeroConteo = 0;
  String _mensaje = '';
  bool _nuevoRecord = false;
  bool _empezo = false;
  bool _cerrado = false;
  int? _carrilOprimido;

  /// Segundo en que se toco cada ficha, para desvanecerla.
  final List<double> _instantes = [];

  MotorJuego get motor => _motor;
  FaseJuego get fase => _fase;
  int get numeroConteo => _numeroConteo;
  String get mensaje => _mensaje;
  bool get nuevoRecord => _nuevoRecord;
  int? get carrilOprimido => _carrilOprimido;

  /// Primera ficha que hay que dibujar: incluye las recien tocadas.
  int get primeraVisible {
    return (_motor.siguiente - _tocadasVisibles).clamp(0, _fichas.length);
  }

  double instanteDe(int ficha) => _instantes[ficha];

  RecordCancion get record => _progreso.recordDe(cancion.id);
  bool get enPartida => _fase == FaseJuego.jugando || _fase == FaseJuego.conteo;

  MotorJuego _nuevoMotor() {
    return MotorJuego(
      fichas: mezclarCarriles(_fichas, _azar),
      tiempoVisible: cancion.nivel.tiempoVisible,
    );
  }

  Future<void> cargar() async {
    _cambiarFase(FaseJuego.cargando);
    try {
      _fichas = await _repositorio.leer(cancion.rutaNotas);
      await _audio.cargarCancion(cancion.rutaAudio);
    } on Object catch (error) {
      debugPrint('No se pudo cargar ${cancion.id}: $error');
      if (!_cerrado) _cambiarFase(FaseJuego.error);
      return;
    }
    if (!_cerrado) await repetir();
  }

  Future<void> repetir() async {
    _conteo?.cancel();
    await _audio.detenerCancion();
    if (_cerrado) return;
    _motor = _nuevoMotor();
    _reloj = RelojCancion();
    tiempo.value = 0;
    _mensaje = '';
    _nuevoRecord = false;
    _empezo = false;
    _carrilOprimido = null;
    _instantes.clear();
    _contar();
  }

  void _contar() {
    _numeroConteo = 3;
    _cambiarFase(FaseJuego.conteo);
    _conteo?.cancel();
    _conteo = Timer.periodic(_pasoConteo, (reloj) {
      _numeroConteo--;
      if (_numeroConteo > 0) {
        notifyListeners();
        return;
      }
      reloj.cancel();
      _arrancar();
    });
  }

  void _arrancar() {
    if (_empezo) {
      _audio.reanudarCancion();
    } else {
      _audio.iniciarCancion(volumen: _ajustes.actuales.volumenMusica);
      _empezo = true;
    }
    _cambiarFase(FaseJuego.jugando);
  }

  /// Avanza un cuadro. [segundos] es lo que paso desde el anterior.
  void avanzar(double segundos) {
    if (_fase != FaseJuego.jugando) return;
    _reloj.avanzar(segundos, _audio.posicion);
    // El retraso es de reloj real: en la cancion pesa mas si va mas rapida.
    final retraso = _ajustes.actuales.retrasoMs / 1000 * _reloj.velocidad;
    tiempo.value = _reloj.tiempo - retraso;
    _motor.avanzar(tiempo.value);
    _revisarFinal();
    if (_fase == FaseJuego.jugando && _motor.terminoVuelta(tiempo.value)) {
      _empezarVuelta();
    }
  }

  /// La cancion se acabo: suena otra vez desde el principio y mas rapida.
  void _empezarVuelta() {
    _motor.empezarVuelta(mezclarCarriles(_fichas, _azar));
    _instantes.clear();
    _reloj = RelojCancion()..velocidad = _motor.velocidad;
    tiempo.value = 0;
    unawaited(_audio.detenerCancion());
    _audio
      ..iniciarCancion(volumen: _ajustes.actuales.volumenMusica)
      ..cambiarVelocidad(_motor.velocidad);
    _mensaje = '¡Vuelta ${_motor.vuelta + 1}, más rápido!';
    notifyListeners();
  }

  void tocar(int carril) {
    if (_fase != FaseJuego.jugando) return;
    _carrilOprimido = carril;
    final estrellasAntes = _motor.estrellas;
    final resultado = _motor.tocar(carril, tiempo.value);
    if (resultado == ResultadoToque.ignorado) return;
    if (resultado == ResultadoToque.fallo) {
      _revisarFinal();
      return;
    }
    _instantes.add(tiempo.value);
    if (_ajustes.actuales.vibracion) unawaited(HapticFeedback.lightImpact());
    _mensaje = _fraseDe(resultado);
    if (_motor.estrellas > estrellasAntes &&
        _motor.siguiente < _fichas.length) {
      _reloj.velocidad = _motor.velocidad;
      _audio.cambiarVelocidad(_motor.velocidad);
      _mensaje = '¡Más rápido!';
    }
    notifyListeners();
  }

  void soltar() {
    _carrilOprimido = null;
    if (_fase != FaseJuego.jugando || _motor.sostenida == null) return;
    _motor.soltar(tiempo.value);
    notifyListeners();
  }

  void pausar() {
    if (!enPartida) return;
    _conteo?.cancel();
    _audio.pausarCancion();
    _cambiarFase(FaseJuego.pausa);
  }

  void seguir() {
    if (_fase == FaseJuego.pausa) _contar();
  }

  String _fraseDe(ResultadoToque resultado) {
    if (resultado != ResultadoToque.perfecto) return 'Bien';
    final frase = _frases[_motor.racha ~/ 8 % _frases.length];
    return _motor.racha > 1 ? '$frase ×${_motor.racha}' : frase;
  }

  void _revisarFinal() {
    if (_motor.estado == EstadoPartida.jugando) return;
    unawaited(_audio.detenerCancion());
    if (_ajustes.actuales.vibracion) {
      unawaited(HapticFeedback.heavyImpact());
    }
    _nuevoRecord = _progreso.registrar(
      cancion.id,
      RecordCancion(
        puntos: _motor.puntaje,
        estrellas: _motor.estrellasGanadas,
      ),
    );
    _cambiarFase(FaseJuego.perdida);
  }

  void _cambiarFase(FaseJuego fase) {
    _fase = fase;
    notifyListeners();
  }

  @override
  void dispose() {
    _cerrado = true;
    _conteo?.cancel();
    unawaited(_audio.detenerCancion());
    tiempo.dispose();
    super.dispose();
  }
}
