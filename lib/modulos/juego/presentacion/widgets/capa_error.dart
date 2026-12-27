import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/tema_app.dart';
import '../../../../nucleo/widgets/boton_grande.dart';
import 'velo.dart';

class CapaError extends StatelessWidget {
  const CapaError({
    super.key,
    required this.alReintentar,
    required this.alSalir,
  });

  final VoidCallback alReintentar;
  final VoidCallback alSalir;

  @override
  Widget build(BuildContext context) {
    return Velo(
      children: [
        Text(
          'No pudimos cargar la canción',
          textAlign: TextAlign.center,
          style: estiloTitulo(32, color: Colors.white),
        ),
        const SizedBox(height: 24),
        BotonGrande(texto: 'Intentar otra vez', alOprimir: alReintentar),
        const SizedBox(height: 12),
        BotonGrande(texto: 'Canciones', alOprimir: alSalir, principal: false),
      ],
    );
  }
}
