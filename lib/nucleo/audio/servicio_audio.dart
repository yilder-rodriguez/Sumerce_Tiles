import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

/// Lo que el juego necesita del sonido, sin saber que paquete lo hace.
abstract interface class ServicioAudio {
  Future<void> prepararTeclas();
  Future<void> cargarCancion(String ruta);

  void iniciarCancion({required double volumen});
  void pausarCancion();
  void reanudarCancion();
  void cambiarVelocidad(double velocidad);
  Future<void> detenerCancion();

  /// Segundo exacto por el que va la cancion.
  double get posicion;

  void tocarNota(int indice, {required double volumen});
}

class ServicioAudioSoloud implements ServicioAudio {
  static const int _cantidadNotas = 8;
  static const int _muestrasPorSegundo = 44100;

  /// En la web un buffer pequeno hace que la musica se trabe.
  static const int _buffer = kIsWeb ? 4096 : 2048;

  final SoLoud _motor = SoLoud.instance;
  final List<AudioSource> _notas = [];

  AudioSource? _cancion;
  SoundHandle? _sonando;
  double _velocidad = 1;
  Future<void>? _preparacion;

  @override
  Future<void> prepararTeclas() {
    return _preparacion ??= _cargarTeclas();
  }

  Future<void> _cargarTeclas() async {
    try {
      if (!_motor.isInitialized)
        await _motor.init(
          sampleRate: _muestrasPorSegundo,
          bufferSize: _buffer,
        );
      for (var i = _notas.length; i < _cantidadNotas; i++) {
        _notas.add(await _motor.loadAsset('assets/sonidos/nota_$i.wav'));
      }
    } on Object {
      // Se olvida el intento fallido para poder probar otra vez.
      _preparacion = null;
      rethrow;
    }
  }

  @override
  Future<void> cargarCancion(String ruta) async {
    await prepararTeclas();
    await detenerCancion();
    final anterior = _cancion;
    _cancion = null;
    if (anterior != null) await _motor.disposeSource(anterior);
    _cancion = await _motor.loadAsset(ruta);
  }

  @override
  void iniciarCancion({required double volumen}) {
    final cancion = _cancion;
    if (cancion == null) return;
    final sonando = _motor.play(cancion, volume: volumen);
    _motor.setProtectVoice(sonando, true);
    _sonando = sonando;
    _velocidad = 1;
  }

  @override
  void pausarCancion() => _conCancion((s) => _motor.setPause(s, true));

  @override
  void reanudarCancion() => _conCancion((s) => _motor.setPause(s, false));

  @override
  void cambiarVelocidad(double velocidad) {
    _velocidad = velocidad;
    _conCancion((s) => _motor.setRelativePlaySpeed(s, velocidad));
  }

  @override
  Future<void> detenerCancion() async {
    final sonando = _sonando;
    _sonando = null;
    if (sonando != null && _motor.getIsValidVoiceHandle(sonando)) {
      await _motor.stop(sonando);
    }
  }

  @override
  double get posicion {
    final sonando = _sonando;
    if (sonando == null || !_motor.getIsValidVoiceHandle(sonando)) return 0;
    final leido = _motor.getPosition(sonando).inMicroseconds / 1e6;
    // Lo que ya se leyo pero todavia no ha sonado.
    return leido - _buffer / _muestrasPorSegundo * _velocidad;
  }

  @override
  void tocarNota(int indice, {required double volumen}) {
    if (volumen <= 0) return;
    if (_notas.length < _cantidadNotas) {
      // La web solo deja sonar despues del primer toque: aqui se prepara.
      unawaited(prepararTeclas().catchError((Object _) {}));
      return;
    }
    _motor.play(_notas[indice % _cantidadNotas], volume: volumen);
  }

  void _conCancion(void Function(SoundHandle sonando) accion) {
    final sonando = _sonando;
    if (sonando != null && _motor.getIsValidVoiceHandle(sonando)) {
      accion(sonando);
    }
  }
}
