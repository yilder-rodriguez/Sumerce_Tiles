import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../../canciones/canciones.dart';

/// Entretiene mientras carga: un piano para tocar y un dato del lugar.
class CapaCarga extends StatefulWidget {
  const CapaCarga({
    super.key,
    required this.cancion,
    required this.alTocarTecla,
  });

  final Cancion cancion;
  final ValueChanged<int> alTocarTecla;

  @override
  State<CapaCarga> createState() => _CapaCargaState();
}

class _CapaCargaState extends State<CapaCarga> {
  /// Si carga antes de esto, la pantalla ni aparece.
  static const Duration _espera = Duration(milliseconds: 350);

  late final Timer _reloj;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _reloj = Timer(_espera, () => setState(() => _visible = true));
  }

  @override
  void dispose() {
    _reloj.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();
    return ColoredBox(
      color: const Color(0xD9061A17),
      child: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Text(
              'Cargando ${widget.cancion.titulo}',
              textAlign: TextAlign.center,
              style: estiloTitulo(30, color: Colors.white),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(36, 12, 36, 24),
              child: Text(
                widget.cancion.dato,
                textAlign: TextAlign.center,
                style: estiloTexto(18, color: ColoresApp.textoClaroSuave),
              ),
            ),
            const SizedBox(
              width: 160,
              child: LinearProgressIndicator(
                color: ColoresApp.amarillo,
                backgroundColor: ColoresApp.verdeApagado,
              ),
            ),
            const Spacer(),
            Text(
              'Toque mientras tanto',
              style: estiloTexto(16, color: Colors.white),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < 8; i++)
                    Expanded(
                      child: _TeclaPiano(
                        alTocar: () => widget.alTocarTecla(i),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TeclaPiano extends StatefulWidget {
  const _TeclaPiano({required this.alTocar});

  final VoidCallback alTocar;

  @override
  State<_TeclaPiano> createState() => _TeclaPianoState();
}

class _TeclaPianoState extends State<_TeclaPiano> {
  bool _oprimida = false;

  void _cambiar(bool oprimida) => setState(() => _oprimida = oprimida);

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) {
        widget.alTocar();
        _cambiar(true);
      },
      onPointerUp: (_) => _cambiar(false),
      onPointerCancel: (_) => _cambiar(false),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 1.5),
        decoration: BoxDecoration(
          color: _oprimida ? ColoresApp.amarillo : Colors.white,
          borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(12)),
        ),
      ),
    );
  }
}
