import 'package:material_ui/material_ui.dart';

import '../dominio/insignia.dart';

/// Dibuja una insignia. Si es null, dibuja una tecla vacia.
class DibujoInsignia extends StatelessWidget {
  const DibujoInsignia({
    super.key,
    required this.insignia,
    required this.tamano,
    this.colorVacia = const Color(0xFF7E9C94),
    this.ganada = true,
  });

  final Insignia? insignia;
  final double tamano;
  final Color colorVacia;

  /// En false se ve gris: todavia falta por ganar.
  final bool ganada;

  @override
  Widget build(BuildContext context) {
    final insignia = this.insignia;
    if (insignia == null) return _TeclaVacia(tamano: tamano, color: colorVacia);
    final variante = ganada ? '' : '_gris';
    return Image.asset(
      'assets/insignias/${insignia.name}$variante.png',
      width: tamano,
      height: tamano,
      semanticLabel:
          'Insignia ${insignia.nombre}${ganada ? '' : ', por ganar'}',
    );
  }
}

class _TeclaVacia extends StatelessWidget {
  const _TeclaVacia({required this.tamano, required this.color});

  final double tamano;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Sin insignia',
      child: SizedBox.square(
        dimension: tamano,
        child: Center(
          child: Container(
            width: tamano * .52,
            height: tamano * .7,
            decoration: BoxDecoration(
              border: Border.all(color: color, width: 3),
              borderRadius: BorderRadius.vertical(
                top: const Radius.circular(6),
                bottom: Radius.circular(tamano * .16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
