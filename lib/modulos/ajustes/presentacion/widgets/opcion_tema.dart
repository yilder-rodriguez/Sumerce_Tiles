import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../../../nucleo/widgets/paisaje.dart';

/// Tarjeta para escoger el modo claro o el oscuro.
class OpcionTema extends StatelessWidget {
  const OpcionTema({
    super.key,
    required this.oscuro,
    required this.activa,
    required this.alEscoger,
  });

  final bool oscuro;
  final bool activa;
  final VoidCallback alEscoger;

  @override
  Widget build(BuildContext context) {
    final colores = oscuro ? ColoresApp.oscuro : ColoresApp.claro;
    return Semantics(
      button: true,
      selected: activa,
      child: GestureDetector(
        onTap: alEscoger,
        child: Container(
          clipBehavior: Clip.antiAlias,
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: activa
                ? Border.all(color: ColoresApp.amarillo, width: 4)
                : null,
          ),
          decoration: BoxDecoration(
            color: colores.cielo(0),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 66,
                child: Theme(
                  data: oscuro ? TemaApp.oscuro : TemaApp.claro,
                  child: const Paisaje(indice: 0),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 9),
                child: Text(
                  oscuro ? 'Oscuro' : 'Claro',
                  style: estiloTexto(
                    17,
                    color: oscuro ? Colors.white : ColoresApp.tinta,
                    fuerte: true,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
