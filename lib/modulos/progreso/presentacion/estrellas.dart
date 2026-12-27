import 'package:material_ui/material_ui.dart';

import '../../../nucleo/constantes.dart';

class Estrellas extends StatelessWidget {
  const Estrellas({
    super.key,
    required this.ganadas,
    required this.color,
    this.tamano = 22,
  });

  final int ganadas;
  final Color color;
  final double tamano;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$ganadas de $estrellasMaximas estrellas',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < estrellasMaximas; i++)
            Icon(
              i < ganadas ? Icons.star_rounded : Icons.star_outline_rounded,
              size: tamano,
              color: color,
            ),
        ],
      ),
    );
  }
}
