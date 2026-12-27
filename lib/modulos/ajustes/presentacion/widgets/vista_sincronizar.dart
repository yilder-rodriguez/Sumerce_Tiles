import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/audio/servicio_audio.dart';
import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../../../nucleo/widgets/boton_grande.dart';
import '../../dominio/medidor_retraso.dart';

/// Mide cuanto tarda el sonido en llegar, con golpes que se tocan al tiempo.
class VistaSincronizar extends StatefulWidget {
  const VistaSincronizar({
    super.key,
    required this.audio,
    required this.retrasoActual,
    required this.alGuardar,
  });

  final ServicioAudio audio;
  final int retrasoActual;
  final ValueChanged<int> alGuardar;

  @override
  State<VistaSincronizar> createState() => _VistaSincronizarState();
}

class _VistaSincronizarState extends State<VistaSincronizar> {
  static const Duration _entreGolpes = Duration(milliseconds: 700);

  final Stopwatch _cronometro = Stopwatch();
  MedidorRetraso _medidor = MedidorRetraso();
  Timer? _golpes;

  bool get _midiendo => _golpes?.isActive ?? false;

  @override
  void dispose() {
    _golpes?.cancel();
    super.dispose();
  }

  Future<void> _empezar() async {
    try {
      await widget.audio.prepararTeclas();
    } on Object catch (error) {
      debugPrint('No se pudo preparar el sonido: $error');
      return;
    }
    if (!mounted) return;
    _golpes?.cancel();
    _medidor = MedidorRetraso();
    _cronometro
      ..reset()
      ..start();
    setState(() {
      _golpes = Timer.periodic(_entreGolpes, (_) {
        _medidor.anotarGolpe(_cronometro.elapsedMilliseconds);
        widget.audio.tocarNota(4, volumen: 1);
      });
    });
  }

  void _tocar() {
    if (!_midiendo) return;
    _medidor.anotarToque(_cronometro.elapsedMilliseconds);
    if (_medidor.listo) {
      _golpes?.cancel();
      widget.alGuardar(_medidor.retrasoMs);
    }
    setState(() {});
  }

  String get _estado {
    if (_midiendo) return 'Siga el golpe';
    if (_medidor.listo) return 'Quedó ajustado: ${_medidor.retrasoMs} ms';
    return 'Ajuste actual: ${widget.retrasoActual} ms';
  }

  @override
  Widget build(BuildContext context) {
    final colores = context.colores;
    final texto = estiloTexto(17, color: colores.textoPanel);
    return Column(
      children: [
        Text(
          'Póngase los audífonos que va a usar. Van a sonar unos golpes: '
          'toque la tecla al tiempo con cada uno.',
          textAlign: TextAlign.center,
          style: texto,
        ),
        const SizedBox(height: 16),
        Listener(
          onPointerDown: (_) => _tocar(),
          child: Container(
            width: 130,
            height: 190,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colores.esOscuro ? Colors.white : ColoresApp.tinta,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
                bottom: Radius.circular(26),
              ),
            ),
            child: Text(
              _medidor.listo ? 'Listo' : '${_medidor.faltan}',
              style: estiloTitulo(
                40,
                color: colores.esOscuro ? ColoresApp.tinta : Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(_estado, style: texto),
        const SizedBox(height: 16),
        BotonGrande(
          texto: 'Empezar',
          alOprimir: () => unawaited(_empezar()),
        ),
      ],
    );
  }
}
