import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/constantes.dart';
import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../../../nucleo/widgets/boton_grande.dart';

/// Muestra la llave de Bre-B para quien quiera apoyar el juego.
class VistaApoyo extends StatefulWidget {
  const VistaApoyo({super.key});

  @override
  State<VistaApoyo> createState() => _VistaApoyoState();
}

class _VistaApoyoState extends State<VistaApoyo> {
  bool _copiada = false;

  Future<void> _copiar() async {
    await Clipboard.setData(const ClipboardData(text: llaveApoyo));
    if (mounted) setState(() => _copiada = true);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.colores.textoPanel;
    final texto = estiloTexto(17, color: color);
    return Column(
      children: [
        const SizedBox(height: 8),
        Text(
          '¿Le gusta el juego, sumerce? Puede apoyarnos con lo que quiera.',
          textAlign: TextAlign.center,
          style: texto,
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset(
            rutaQrApoyo,
            width: 240,
            semanticLabel: 'Código QR de Bre-B para apoyar el juego',
          ),
        ),
        const SizedBox(height: 16),
        InkWell(
          onTap: () => unawaited(_copiar()),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(llaveApoyo, style: estiloTitulo(26, color: color)),
          ),
        ),
        const SizedBox(height: 8),
        BotonGrande(
          texto: _copiada ? 'Llave copiada' : 'Copiar llave',
          alOprimir: () => unawaited(_copiar()),
        ),
        const SizedBox(height: 12),
        Text(
          'Escanee el código o pegue la llave en la app de su banco.',
          textAlign: TextAlign.center,
          style: texto,
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
