import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../nucleo/audio/servicio_audio.dart';
import '../../../nucleo/tema/colores_app.dart';
import '../../../nucleo/tema/tema_app.dart';
import 'ajustes_controlador.dart';
import 'widgets/vista_apoyo.dart';
import 'widgets/vista_creditos.dart';
import 'widgets/vista_principal.dart';
import 'widgets/vista_sincronizar.dart';

enum SeccionAjustes {
  principal('Ajustes'),
  sincronizar('Sincronizar sonido'),
  creditos('Créditos'),
  apoyo('Apoyar el juego');

  const SeccionAjustes(this.titulo);

  final String titulo;
}

/// Panel que sube desde abajo con todos los ajustes.
class PanelAjustes extends StatefulWidget {
  const PanelAjustes({
    super.key,
    required this.controlador,
    required this.audio,
  });

  final AjustesControlador controlador;
  final ServicioAudio audio;

  static void mostrar(
    BuildContext context, {
    required AjustesControlador controlador,
    required ServicioAudio audio,
  }) {
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: Colors.transparent,
        builder: (_) => PanelAjustes(controlador: controlador, audio: audio),
      ),
    );
  }

  @override
  State<PanelAjustes> createState() => _PanelAjustesState();
}

class _PanelAjustesState extends State<PanelAjustes> {
  SeccionAjustes _seccion = SeccionAjustes.principal;

  void _abrir(SeccionAjustes seccion) => setState(() => _seccion = seccion);

  @override
  Widget build(BuildContext context) {
    final colores = context.colores;
    return Material(
      color: colores.panel,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _titulo(colores.textoPanel),
              ListenableBuilder(
                listenable: widget.controlador,
                builder: (context, _) => _vista(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _titulo(Color color) {
    final esPrincipal = _seccion == SeccionAjustes.principal;
    return Row(
      children: [
        if (!esPrincipal)
          IconButton(
            onPressed: () => _abrir(SeccionAjustes.principal),
            tooltip: 'Volver a ajustes',
            icon: Icon(Icons.arrow_back_rounded, color: color),
          ),
        Expanded(
          child: Text(_seccion.titulo, style: estiloTitulo(26, color: color)),
        ),
        IconButton(
          onPressed: () => Navigator.of(context).pop(),
          tooltip: 'Cerrar',
          icon: Icon(Icons.close_rounded, color: color),
        ),
      ],
    );
  }

  Widget _vista() {
    return switch (_seccion) {
      SeccionAjustes.principal => VistaPrincipal(
          controlador: widget.controlador,
          alAbrir: _abrir,
        ),
      SeccionAjustes.sincronizar => VistaSincronizar(
          audio: widget.audio,
          retrasoActual: widget.controlador.actuales.retrasoMs,
          alGuardar: (ms) => widget.controlador.cambiar(
            widget.controlador.actuales.copiar(retrasoMs: ms),
          ),
        ),
      SeccionAjustes.creditos => const VistaCreditos(),
      SeccionAjustes.apoyo => const VistaApoyo(),
    };
  }
}
