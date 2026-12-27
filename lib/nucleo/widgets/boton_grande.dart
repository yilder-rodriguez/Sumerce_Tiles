import 'package:material_ui/material_ui.dart';

import '../tema/colores_app.dart';
import '../tema/tema_app.dart';

class BotonGrande extends StatelessWidget {
  const BotonGrande({
    super.key,
    required this.texto,
    required this.alOprimir,
    this.principal = true,
  });

  final String texto;
  final VoidCallback alOprimir;
  final bool principal;

  @override
  Widget build(BuildContext context) {
    final color = principal ? ColoresApp.tinta : Colors.white;
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: TextButton(
        onPressed: alOprimir,
        style: TextButton.styleFrom(
          backgroundColor:
              principal ? ColoresApp.amarillo : ColoresApp.verdeApagado,
          foregroundColor: color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Text(texto, style: estiloTitulo(22, color: color)),
      ),
    );
  }
}
