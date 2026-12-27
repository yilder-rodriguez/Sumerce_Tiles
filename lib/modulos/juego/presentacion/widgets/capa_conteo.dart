import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/plataforma.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../teclado.dart';

/// Cuenta 3, 2, 1. En computador recuerda con que teclas se juega.
class CapaConteo extends StatelessWidget {
  const CapaConteo({super.key, required this.numero});

  final int numero;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$numero', style: estiloTitulo(150, color: Colors.white)),
            if (esComputador)
              Text(
                'Juegue con ${letrasCarriles.join('  ')}',
                style: estiloTitulo(26, color: Colors.white),
              ),
          ],
        ),
      ),
    );
  }
}
