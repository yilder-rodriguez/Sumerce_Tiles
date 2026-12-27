import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../nucleo/audio/servicio_audio.dart';
import '../../../nucleo/constantes.dart';
import '../../../nucleo/plataforma.dart';
import '../../ajustes/ajustes.dart';
import '../../canciones/canciones.dart';
import '../../progreso/progreso.dart';
import '../datos/repositorio_fichas.dart';
import 'juego_controlador.dart';
import 'teclado.dart';
import 'widgets/capa_carga.dart';
import 'widgets/capa_conteo.dart';
import 'widgets/capa_error.dart';
import 'widgets/capa_pausa.dart';
import 'widgets/capa_resultado.dart';
import 'widgets/encabezado_juego.dart';
import 'widgets/fondo_juego.dart';
import 'widgets/pintor_fichas.dart';

class PantallaJuego extends StatefulWidget {
  const PantallaJuego({
    super.key,
    required this.cancion,
    required this.audio,
    required this.ajustes,
    required this.progreso,
    required this.fichas,
  });

  final Cancion cancion;
  final ServicioAudio audio;
  final AjustesControlador ajustes;
  final ProgresoControlador progreso;
  final RepositorioFichas fichas;

  @override
  State<PantallaJuego> createState() => _PantallaJuegoState();
}

class _PantallaJuegoState extends State<PantallaJuego>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final JuegoControlador _controlador = JuegoControlador(
    cancion: widget.cancion,
    audio: widget.audio,
    ajustes: widget.ajustes,
    progreso: widget.progreso,
    repositorio: widget.fichas,
  );
  late final Ticker _ticker = createTicker(_cuadro);
  final FocusNode _foco = FocusNode(debugLabel: 'Juego');
  Duration _anterior = Duration.zero;

  /// Dedo o tecla que mantiene oprimida la ultima ficha.
  Object? _origen;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controlador.addListener(_recuperarTeclado);
    unawaited(_controlador.cargar());
    unawaited(_ticker.start());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _controlador.pausar();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker.dispose();
    _foco.dispose();
    _controlador.dispose();
    super.dispose();
  }

  /// Tras oprimir un boton, el teclado vuelve a las fichas.
  void _recuperarTeclado() {
    if (_controlador.fase == FaseJuego.conteo) _foco.requestFocus();
  }

  void _cuadro(Duration transcurrido) {
    final segundos = (transcurrido - _anterior).inMicroseconds / 1e6;
    _anterior = transcurrido;
    _controlador.avanzar(segundos);
  }

  void _oprimir(Object origen, int carril) {
    _origen = origen;
    _controlador.tocar(carril);
  }

  void _soltar(Object origen) {
    if (origen != _origen) return;
    _origen = null;
    _controlador.soltar();
  }

  void _alBajarDedo(PointerDownEvent evento, double ancho) {
    final carril = evento.localPosition.dx * cantidadCarriles ~/ ancho;
    _oprimir(evento.pointer, carril.clamp(0, cantidadCarriles - 1));
  }

  KeyEventResult _alUsarTeclado(FocusNode foco, KeyEvent evento) {
    final tecla = evento.logicalKey;
    final carril = carrilDeTecla(tecla);
    if (carril != null) {
      if (evento is KeyDownEvent) _oprimir(tecla, carril);
      if (evento is KeyUpEvent) _soltar(tecla);
      return KeyEventResult.handled;
    }
    if (evento is KeyDownEvent && esTeclaPausa(tecla)) {
      if (_controlador.fase == FaseJuego.pausa) {
        _controlador.seguir();
        return KeyEventResult.handled;
      }
      if (_controlador.enPartida) {
        _controlador.pausar();
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  void _salir() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Focus(
        focusNode: _foco,
        autofocus: true,
        onKeyEvent: _alUsarTeclado,
        child: Stack(
          fit: StackFit.expand,
          children: [
            FondoJuego(cancion: widget.cancion),
            ListenableBuilder(
              listenable: _controlador,
              builder: (context, _) => _partida(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _partida() {
    final fase = _controlador.fase;
    return PopScope(
      // Atras durante la partida pausa en vez de salir.
      canPop: fase != FaseJuego.jugando,
      onPopInvokedWithResult: (salio, _) {
        if (!salio) _controlador.pausar();
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (fase != FaseJuego.cargando && fase != FaseJuego.error) ...[
            _tablero(),
            RepaintBoundary(child: EncabezadoJuego(controlador: _controlador)),
          ],
          ..._capas(fase),
        ],
      ),
    );
  }

  Widget _tablero() {
    return LayoutBuilder(
      builder: (context, medidas) => Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (evento) => _alBajarDedo(evento, medidas.maxWidth),
        onPointerUp: (evento) => _soltar(evento.pointer),
        onPointerCancel: (evento) => _soltar(evento.pointer),
        child: RepaintBoundary(
          child: CustomPaint(
            painter: PintorFichas(_controlador, conLetras: esComputador),
            size: Size.infinite,
          ),
        ),
      ),
    );
  }

  List<Widget> _capas(FaseJuego fase) {
    return switch (fase) {
      FaseJuego.cargando => [
          CapaCarga(
            cancion: widget.cancion,
            alTocarTecla: (indice) => widget.audio.tocarNota(
              indice,
              volumen: volumenPiano,
            ),
          ),
        ],
      FaseJuego.error => [
          CapaError(
            alReintentar: () => unawaited(_controlador.cargar()),
            alSalir: _salir,
          ),
        ],
      FaseJuego.conteo => [
          CapaConteo(numero: _controlador.numeroConteo),
        ],
      FaseJuego.jugando => const [],
      FaseJuego.pausa => [
          CapaPausa(
            alSeguir: _controlador.seguir,
            alRepetir: () => unawaited(_controlador.repetir()),
            alSalir: _salir,
          ),
        ],
      FaseJuego.perdida || FaseJuego.ganada => [
          CapaResultado(
            controlador: _controlador,
            alRepetir: () => unawaited(_controlador.repetir()),
            alSalir: _salir,
          ),
        ],
    };
  }
}
