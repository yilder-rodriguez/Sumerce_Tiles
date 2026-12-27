import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/tema_app.dart';
import '../../../../nucleo/widgets/boton_grande.dart';
import 'velo.dart';

class CapaPausa extends StatelessWidget {
  const CapaPausa({
    super.key,
    required this.alSeguir,
    required this.alRepetir,
    required this.alSalir,
  });

  final VoidCallback alSeguir;
  final VoidCallback alRepetir;
  final VoidCallback alSalir;

  @override
  Widget build(BuildContext context) {
    return Velo(
      children: [
        Text('Pausa', style: estiloTitulo(48, color: Colors.white)),
        const SizedBox(height: 24),
        BotonGrande(texto: 'Seguir', alOprimir: alSeguir),
        const SizedBox(height: 12),
        BotonGrande(
          texto: 'Otra vez',
          alOprimir: alRepetir,
          principal: false,
        ),
        const SizedBox(height: 12),
        BotonGrande(texto: 'Canciones', alOprimir: alSalir, principal: false),
      ],
    );
  }
}
