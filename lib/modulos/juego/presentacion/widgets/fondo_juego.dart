import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/widgets/paisaje.dart';
import '../../../canciones/canciones.dart';

/// Foto del lugar, oscurecida. Se dibuja una sola vez por partida.
class FondoJuego extends StatelessWidget {
  const FondoJuego({super.key, required this.cancion});

  final Cancion cancion;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Paisaje(indice: cancion.indice, foto: cancion.rutaFoto),
          const ColoredBox(color: Color(0x80061A17)),
        ],
      ),
    );
  }
}
